# Sysmon PowerShell Network Activity Investigation

## Описание проекта

Учебный проект по обнаружению и расследованию сетевой активности процессов PowerShell с использованием Sysmon и Windows PowerShell.

Основная задача — выявлять исходящие сетевые соединения, инициированные PowerShell, связывать сетевую активность с созданием процессов и анализировать контекст их выполнения.

В проекте реализован PowerShell detection script, который собирает события Sysmon, применяет Detection Logic и выполняет корреляцию событий для дальнейшего расследования.

## Цели проекта

- Получение и анализ сетевых событий Sysmon (Event ID 3).
- Обнаружение исходящих сетевых соединений PowerShell.
- Корреляция сетевой активности с событиями создания процессов (Event ID 1).
- Анализ метаданных процессов: `CommandLine`, `User`, `ParentImage`.
- Разработка Detection Logic и оценка возможных false positives.

## Среда разработки

- Windows 11
- Windows PowerShell
- Sysmon
- Ubuntu (WSL)
- Git

## Структура проекта

```text
sysmon-powershell-network-investigation/
├── README.md
├── scripts/
│   └── detect-powershell-network.ps1
├── detection/
│   └── detection-logic.md
└── investigation/
    └── investigation-summary.md
```

## Сценарий обнаружения (Detection Scenario)

Скрипт анализирует Sysmon Event ID 3 и ищет сетевые соединения, соответствующие следующим условиям:

- `Image` соответствует `powershell.exe` или `pwsh.exe`.
- `DestinationPort` равен `443`.
- `Initiated` равен `true`.
- `DestinationIp` не равен `127.0.0.1` или `::1`.

Для найденных сетевых событий скрипт ищет соответствующие события Sysmon Event ID 1 и связывает их по `ProcessGuid`.

## Запуск (Usage)

Скрипт поддерживает следующие параметры:

| Параметр | По умолчанию | Назначение |
|---|---:|---|
| `LookbackMinutes` | `60` | Период поиска сетевых событий в минутах |
| `ProcessLookbackHours` | `24` | Период поиска событий создания процессов в часах |

Стандартный запуск из Windows PowerShell:

```powershell
.\scripts\detect-powershell-network.ps1
```

Запуск с пользовательскими временными диапазонами:

```powershell
.\scripts\detect-powershell-network.ps1 -LookbackMinutes 120 -ProcessLookbackHours 48
```

Для чтения журнала Sysmon у пользователя должны быть соответствующие разрешения.

## Результаты проекта (Project Artifacts)

- `scripts/detect-powershell-network.ps1` — скрипт обнаружения и корреляции событий.
- `detection/detection-logic.md` — описание Detection Logic, условий обнаружения и ограничений.
- `investigation/investigation-summary.md` — результаты расследования тестового события и аналитические выводы.

## Ограничения (Limitations)

- Соединение по порту 443 само по себе не доказывает использование HTTPS или наличие вредоносной активности.
- Правило может обнаруживать легитимную сетевую активность PowerShell.
- Исключение loopback-адресов не исключает все возможные локальные или внутренние соединения.
- Отсутствие совпадений не доказывает отсутствие вредоносной активности.
- Корреляция может не состояться, если соответствующее событие Event ID 1 отсутствует в доступном временном диапазоне.
- Скрипт анализирует метаданные Sysmon, а не содержимое сетевого трафика.

Все обнаружения требуют дополнительного анализа контекста перед формированием выводов о потенциальной угрозе.
