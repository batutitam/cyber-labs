# Cyber Labs — Red Team Engineering Portfolio

Репозиторий для системного изучения Cybersecurity с целевой специализацией **Red Team Engineering** и основным фокусом на **Web Application Security и API Security**.

Здесь собраны практические проекты, исследования, технические заметки и результаты лабораторных работ.

## Основная цель

Развитие инженерных компетенций в следующих направлениях:

- Networking Fundamentals.
- Linux и Windows Infrastructure.
- Web Technologies.
- Web Application Security.
- API Security.
- Reconnaissance.
- Red Team Operations.
- Active Directory Security.
- Detection Awareness.

Основной принцип обучения: сначала понимание технологий и механизмов, затем исследование их безопасности и применение инструментов.

## Учебная программа

Полная последовательность обучения, модули, сроки и критерии перехода описаны в:

[LEARNING-PLAN.md](./LEARNING-PLAN.md)

Текущий прогресс и история выполненных работ:

[PROGRESS.md](./PROGRESS.md)

## Структура репозитория

```text
cyber-labs/
├── 01-networking/
│   └── network-traffic-analysis/
│
├── 02-infrastructure/
│   ├── linux/
│   │   ├── linux-system-log-analysis/
│   │   └── linux-authentication-log-analysis/
│   │
│   └── windows-endpoint-security/
│       └── sysmon-powershell-network-investigation/
│
├── 03-web-api-security/
│   └── http-fundamentals/
│       └── http-server-lab/
│
├── 04-red-team-operations/
│
├── 05-detection-engineering/
│
├── LEARNING-PLAN.md
├── PROGRESS.md
├── README.md
└── .gitignore
```

Структура отражает целевую организацию портфолио. Новые каталоги будут добавляться по мере появления завершённых проектов.

## Опубликованные проекты

### 01 — Networking

**Network Traffic Analysis**

- DNS analysis.
- TCP handshake.
- HTTP traffic.
- TShark.
- PCAP investigation.

### 02 — Infrastructure

**Linux System Log Analysis**

Исследование системных журналов Linux.

**Linux Authentication Log Analysis**

Анализ событий аутентификации и журналов входа.

**Sysmon PowerShell Network Investigation**

Исследование PowerShell activity и сетевых событий Windows с использованием Sysmon.

### 03 — Web/API Security

**HTTP Server Lab**

Практическое исследование HTTP-сервера и клиент-серверного взаимодействия.

## Технологии и инструменты

В процессе обучения используются:

- Linux / Ubuntu.
- Windows 11.
- PowerShell.
- Docker / Docker Compose.
- Wireshark / TShark.
- Nmap.
- Burp Suite.
- Python.
- Git / GitHub.
- Wazuh.
- Sysmon.

Список будет расширяться по мере изучения новых направлений.

## Учебная среда

Основная среда:

- Windows 11.
- Ubuntu WSL2.
- Docker Desktop.
- Локальные лабораторные стенды.

Практические исследования проводятся в собственной лаборатории или в средах, где тестирование явно разрешено.

## Стандарты оформления проектов

Каждый завершённый проект должен содержать:

1. **Objective** — цель исследования.
2. **Environment** — используемая среда.
3. **Methodology** — методология.
4. **Tools** — применяемые инструменты.
5. **Execution** — ход выполнения.
6. **Results** — полученные результаты.
7. **Analysis** — анализ и интерпретация.
8. **Lessons Learned** — выводы и полученные знания.

В репозитории запрещено хранить пароли, API keys, токены, приватные ключи и другие секреты.

## Прогресс

Прогресс обучения фиксируется в [PROGRESS.md](./PROGRESS.md).

Программа обучения находится в [LEARNING-PLAN.md](./LEARNING-PLAN.md).

## Принцип работы

Репозиторий предназначен не для накопления случайных команд, а для демонстрации реальных технических компетенций.

Приоритет:
- понимание механизмов;
- самостоятельное исследование;
- воспроизводимые результаты;
- техническая точность;
- качественная документация;
- постепенное усложнение задач.

**Long-term goal: Red Team Engineer — Web/API Security specialization.**