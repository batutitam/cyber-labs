# Detection script for outbound PowerShell network connections.
# Source: Sysmon Event ID 3 and Event ID 1.

param(
    [int]$LookbackMinutes = 60,
    [int]$ProcessLookbackHours = 24
)

# --------------------------------------------------
# 1. Collect Sysmon Event ID 3 - Network Connection
# --------------------------------------------------

$networkEvents = @(
    Get-WinEvent -FilterHashtable @{
        LogName   = 'Microsoft-Windows-Sysmon/Operational'
        Id        = 3
        StartTime = (Get-Date).AddMinutes(-$LookbackMinutes)
    } -ErrorAction SilentlyContinue
)

Write-Host "Collected network events:" $networkEvents.Count

if ($networkEvents.Count -eq 0) {
    Write-Host "No network events found in the selected time window."
    return
}

# --------------------------------------------------
# 2. Normalize network events
# --------------------------------------------------

$networkData = foreach ($event in $networkEvents) {
    [xml]$xml = $event.ToXml()

    $data = @{}

    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = $item.InnerText
    }

    [pscustomobject]@{
        TimeCreated     = $event.TimeCreated
        ProcessGuid     = $data['ProcessGuid']
        ProcessId       = $data['ProcessId']
        Image           = $data['Image']
        User            = $data['User']
        Protocol        = $data['Protocol']
        Initiated       = $data['Initiated']
        SourceIp        = $data['SourceIp']
        SourcePort      = $data['SourcePort']
        DestinationIp   = $data['DestinationIp']
        DestinationPort = $data['DestinationPort']
    }
}

# --------------------------------------------------
# 3. Detection logic
# --------------------------------------------------

$suspiciousConnections = $networkData | Where-Object {
    $_.DestinationPort -eq '443' -and
    ($_.Image -like '*powershell.exe' -or $_.Image -like '*pwsh.exe') -and
    $_.Initiated -eq 'true' -and
    $_.DestinationIp -ne '127.0.0.1' -and
    $_.DestinationIp -ne '::1'
}

Write-Host "Detected PowerShell connections:" $suspiciousConnections.Count

if ($suspiciousConnections.Count -eq 0) {
    Write-Host "No matching connections found."
    return
}

# --------------------------------------------------
# 4. Collect Sysmon Event ID 1 - Process Creation
# --------------------------------------------------

$processEvents = @(
    Get-WinEvent -FilterHashtable @{
        LogName   = 'Microsoft-Windows-Sysmon/Operational'
        Id        = 1
        StartTime = (Get-Date).AddHours(-$ProcessLookbackHours)
    } -ErrorAction SilentlyContinue
)

Write-Host "Collected process creation events:" $processEvents.Count

# --------------------------------------------------
# 5. Normalize process events
# --------------------------------------------------

$processData = foreach ($event in $processEvents) {
    [xml]$xml = $event.ToXml()

    $data = @{}

    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = $item.InnerText
    }

    [pscustomobject]@{
        TimeCreated       = $event.TimeCreated
        ProcessGuid       = $data['ProcessGuid']
        ProcessId         = $data['ProcessId']
        Image             = $data['Image']
        User              = $data['User']
        CommandLine       = $data['CommandLine']
        ParentProcessGuid = $data['ParentProcessGuid']
        ParentProcessId   = $data['ParentProcessId']
        ParentImage       = $data['ParentImage']
        ParentCommandLine = $data['ParentCommandLine']
    }
}

# --------------------------------------------------
# 6. Correlate network events with process creation
# --------------------------------------------------

$investigationResults = foreach ($connection in $suspiciousConnections) {

    $guid = $connection.ProcessGuid

    $process = $processData |
        Where-Object {
            $_.ProcessGuid -eq $guid
        } |
        Select-Object -First 1

    [pscustomobject]@{
        NetworkTime     = $connection.TimeCreated
        ProcessGuid     = $connection.ProcessGuid
        ProcessId       = $connection.ProcessId
        Image           = $connection.Image
        User            = $connection.User
        Protocol        = $connection.Protocol
        DestinationIp   = $connection.DestinationIp
        DestinationPort = $connection.DestinationPort

        ProcessFound    = ($null -ne $process)
        CommandLine     = $process.CommandLine
        ParentImage     = $process.ParentImage
        ParentCommandLine = $process.ParentCommandLine
        ProcessStartTime = $process.TimeCreated
    }
}

# --------------------------------------------------
# 7. Display investigation results
# --------------------------------------------------

Write-Host ""
Write-Host "========== INVESTIGATION RESULTS =========="

$investigationResults | Format-List *
