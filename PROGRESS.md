
# Учебный прогресс — Cybersecurity Engineer → AI Security Engineer

**Версия:** 7 декабря 2026  
**Основная программа:** индивидуальная дорожная карта от 3 декабря 2026  
**GitHub:** https://github.com/batutitam/cyber-labs

> Этот документ — основной журнал состояния обучения. Обновляем его после значимых практических блоков и контрольных точек. Выполнение команды само по себе не означает освоения навыка: необходимо уметь самостоятельно применить метод и объяснить результат.

---

# 1. Стратегическая цель

Сформировать широкий инженерный профиль **Cybersecurity Engineer**, затем развить специализацию **AI Security Engineer**.

Наша цель — не стать узким SOC Analyst или специалистом исключительно по Wazuh.

Развиваем компетенции в направлениях:

- Infrastructure Security
- Network Security
- Windows / Linux Security
- Endpoint Security
- Detection Engineering
- Incident Response
- Security Automation
- IAM / Identity Security
- Application Security
- Cloud Security
- DevSecOps
- AI Application Security
- AI Agent Security
- AI Red Teaming

SOC и Detection Engineering — часть инженерной базы, а не конечная карьерная цель.

## Карьерный ориентир

- Первые тестовые отклики: приблизительно через 2–3 месяца обучения.
- Целевой поиск работы: приблизительно через 3–4 месяца.
- Сроки ориентировочные, не гарантия трудоустройства.
- Не ждём завершения всех девяти этапов для выхода на рынок.

---

# 2. Сводный статус программы

| Этап | Направление | Статус |
|---|---|---|
| 1 | Security Fundamentals | Завершён |
| 2 | Windows & Endpoint Security | Завершён |
| 3 | SIEM & Detection Engineering | В процессе |
| 4 | Python & Security Automation | Не начат |
| 5 | Security Engineering | Не начат |
| 6 | AI Security Fundamentals | Не начат |
| 7 | AI Agents Security | Не начат |
| 8 | AI Red Teaming | Не начат |
| 9 | Advanced AI Security Engineering | Не начат |

Последовательность этапов сохраняется. Изменять её можно только после отдельного обсуждения.

---

# 3. Подтверждённый прогресс

## Stage 1 — Security Fundamentals

**Статус: ЗАВЕРШЁН.**

Изучено и выполнено:

- Networking, TCP/IP.
- HTTP / HTTPS.
- HTTP-запросы и ответы.
- Работа с curl.
- TCP-анализ с tshark.
- Linux и системные журналы.
- journald и journalctl.
- SSH authentication logs.
- Анализ сетевой и системной активности.

Опубликованные лабораторные:

- HTTP Server Lab.
- Network Traffic Analysis Lab.
- Linux System Log Analysis.
- Authentication Log Analysis.

## Stage 2 — Windows & Endpoint Security

**Статус: ЗАВЕРШЁН.**

Изучено и выполнено:

### Windows Security Events

- 4624 — Successful Logon.
- 4625 — Failed Logon.
- 4648 — Explicit Credentials.
- 4672 — Special Privileges Assigned.
- 4688 — Process Creation.

Дополнительно:
- Logon Type.
- Status / SubStatus.
- Audit Policy.
- Command-line auditing.
- Process Tree.
- Parent Process.
- PID и ограничения его использования.
- Logon ID и корреляция событий.

### Sysmon

Изучены события:

- Event ID 1 — Process Create.
- Event ID 3 — Network Connection.
- Event ID 5 — Process Terminated.
- Event ID 7 — Image Loaded.
- Event ID 8 — CreateRemoteThread.
- Event ID 10 — Process Access.
- Event ID 11 — File Create.
- Event ID 12–14 — Registry Events.
- Event ID 16 — Configuration Change.
- Event ID 4 — Service State Changed.
- Event ID 255 — Error.

Дополнительно:
- ProcessGuid для корреляции процессов.
- Сопоставление Sysmon и Windows Security Events.
- PowerShell Operational Logs.
- Event ID 4104.
- Фильтрация и группировка PowerShell-событий.
- Декодирование PowerShell Base64 (UTF-16LE).
- Анализ сетевых соединений и процессов.

**Портфолио:** Sysmon & PowerShell Network Investigation опубликована в GitHub.

---

# 4. Stage 3 — SIEM & Detection Engineering

**Статус: В ПРОЦЕССЕ.**

Основная практическая среда — Wazuh 4.14.11.

## 4.1. Уже изучено и выполнено

### SIEM Fundamentals

- Назначение SIEM.
- Сбор и нормализация событий.
- Parsing.
- Detection Rules.
- Alerts.
- Investigation.
- Различие между SIEM, Detection Engineering и SOC Analyst.

### Wazuh

- Развёртывание Wazuh 4.14.11.
- Docker Desktop + WSL2.
- Manager, Indexer, Dashboard.
- Подключение Windows Agent.
- Работа с Archives.
- Работа с Alerts.
- Различие исходной телеметрии и результатов обнаружения.
- Включение архивирования событий.
- Проверка поступления Windows-событий в архив.

### Custom Rules

Созданы и проверены пользовательские правила:

- 100001.
- 100100.
- 100110.

Изучены:

- if_sid.
- if_matched_sid.
- frequency.
- timeframe.
- Parent Rules.
- Rule ID.
- Rule Level.
- Correlation Rules.

Разобрана цепочка:

60003 → 60600 → 100100.

Получено реальное корреляционное срабатывание уровня 10.

### Detection Engineering

Изучены:

- Detection Hypothesis.
- Detection Logic.
- Testing.
- Tuning & Maintenance.
- False Positive Analysis.
- Context-Based Detection.
- Allowlist и ограничения исключений.
- Различие между событием и доказательством атаки.

### MITRE ATT&CK

Изучены:

- Tactics.
- Techniques.
- Sub-techniques.
- Mapping событий на ATT&CK.
- Ограничения классификации по одному событию.

Разбирали:

- T1059.001 — PowerShell.
- T1003.001 — LSASS Memory.
- T1547 — Boot or Logon Autostart Execution.
- T1087.001 — Local Account Discovery.

Принцип: отдельное событие не всегда доказывает применение конкретной техники.

### Investigation

Проведено сквозное расследование цепочки:

- Windows Event 4625.
- Windows Event 4624.
- Windows Event 4672.
- Sysmon Event 1.
- PowerShell.
- Sysmon Event 3.
- WinRM.
- Logon ID.
- ProcessGuid.

Разбирали различие между подтверждёнными фактами, гипотезами и ограничениями расследования.

---

# 5. Текущая задача Stage 3

## Event Analysis & Correlation — практическое закрепление

**Это текущий приоритет. Не переходить к Sigma раньше контрольной точки.**

Мы уже изучали правила корреляции Wazuh. Сейчас задача не в повторении теории, а в закреплении самостоятельного анализа событий с применением нескольких инструментов.

### Цель

Научиться самостоятельно:

1. Идентифицировать нужные события.
2. Исследовать структуру событий.
3. Извлекать значимые поля.
4. Находить связанные события.
5. Сопоставлять события по различным идентификаторам.
6. Восстанавливать последовательность активности.
7. Проверять гипотезы через дополнительные источники.
8. Формулировать обоснованные выводы.

### Инструменты

| Инструмент | Назначение |
|---|---|
| Wazuh Discover | Поиск и фильтрация событий |
| Wazuh Archives | Анализ исходной телеметрии |
| Wazuh Alerts | Анализ результатов обнаружения |
| Windows Event Viewer | Проверка исходных Windows-событий |
| PowerShell | Поиск, фильтрация, группировка |
| Linux CLI | Анализ журналов и конфигураций |
| jq | Обработка JSON |
| Wazuh Rules | Реализация и проверка Detection Logic |

### Поля и идентификаторы для корреляции

- Timestamp.
- Hostname.
- Agent ID.
- Username.
- Source IP.
- Destination IP.
- Event ID.
- ProcessId.
- ParentProcessId.
- ProcessGuid.
- LogonId.
- CommandLine.
- Image.
- ParentImage.

Важно: использовать только реально присутствующие в событии поля. Не предполагать их наличие заранее.

### Принципы связывания событий

**Временная корреляция:**
- временные метки;
- временные окна;
- последовательность событий.

**Корреляция по пользователю:**
- SubjectUserName;
- TargetUserName;
- User.

**Корреляция по процессам:**
- ProcessGuid;
- ProcessId;
- ParentProcessId;
- Image;
- ParentImage.

**Корреляция по сессии:**
- LogonId.

**Сетевая корреляция:**
- Source IP;
- Destination IP;
- Destination Port;
- Protocol.

Не считать совпадение одного поля достаточным доказательством причинной связи.

Например:
- PID может повторно использоваться.
- Одинаковый IP может принадлежать NAT или общему шлюзу.
- Совпадение имени пользователя не доказывает одну сессию.
- Близость по времени сама по себе не доказывает связь.

---

# 6. Текущая лабораторная точка

Создано контролируемое Windows-событие:

`WAZUH_DETECTION_LAB_01`

Event ID: 4688.

Подтверждено:
- Событие присутствует в Wazuh Archives.
- Событие присутствует в Wazuh Alerts.

Следующий шаг:

1. Исследовать реальный JSON события.
2. Найти фактически присутствующие поля.
3. Использовать фильтры для поиска связанных событий.
4. Проверить результаты через другой инструмент.
5. Начать строить временную линию.

Не менять пользовательские правила без предварительной постановки задачи и понимания проверяемой гипотезы.

---

# 7. Контрольная точка перед Sigma

Переход к Sigma возможен после самостоятельного практического расследования.

Необходимо продемонстрировать:

- Самостоятельный поиск событий.
- Использование нескольких инструментов.
- Фильтрацию и извлечение данных.
- Корреляцию по разным признакам.
- Построение временной линии.
- Понимание ограничений корреляции.
- Разделение фактов и гипотез.
- Обоснованный аналитический вывод.

## Следующий блок — Sigma

После закрытия контрольной точки:

- YAML.
- Sigma Rule Structure.
- logsource.
- detection.
- condition.
- Field Modifiers.
- Selection Logic.
- Correlation Rules.
- MITRE ATT&CK Mapping.
- Перевод собственной Detection Logic в Sigma.
- Проверка переносимости правил.

---

# 8. Остальные этапы программы

## Stage 4 — Python & Security Automation

Темы:

- Python.
- Bash.
- PowerShell.
- REST API.
- JSON.
- Обработка логов.
- Автоматизация security-задач.
- Security Automation Workflows.

Результат: самостоятельные инструменты для сбора, анализа и обработки security-данных.

## Stage 5 — Security Engineering

Темы:

- IAM.
- Active Directory.
- Identity Security.
- Authentication / Authorization.
- Network Security.
- Security Hardening.
- Cloud Security.
- Application Security.
- Web/API Security.
- Secure Coding.
- DevSecOps.
- CI/CD Security.
- Containers.

Результат: широкая инженерная база для защиты инфраструктуры и приложений.

## Stage 6 — AI Security Fundamentals

Темы:

- LLM Architecture.
- AI Threat Surfaces.
- OWASP LLM Top 10.
- Prompt Injection.
- Data Leakage.
- Model and Application Abuse.
- AI Security Controls.
- AI Application Security Testing.

## Stage 7 — AI Agents Security

Темы:

- Agent Architecture.
- Tool Permissions.
- Least Privilege.
- Trust Boundaries.
- Data Leakage.
- Unsafe Actions.
- Tool/API Security.
- Agent Workflows.

## Stage 8 — AI Red Teaming

Темы:

- Jailbreaking.
- Adversarial Testing.
- Vulnerability Assessment.
- Prompt Injection Testing.
- AI Abuse Cases.
- Test Methodology.
- Risk Reporting.
- Mitigation Validation.

## Stage 9 — Advanced AI Security Engineering

Темы:

- AI Security Architecture.
- Security Automation for AI Systems.
- Agent Security Architecture.
- AI System Threat Modeling.
- Security Controls Integration.
- Complex Security Projects.
- Comprehensive Assessments.

---

# 9. Техническое состояние Wazuh

Лабораторная среда:

- WSL Ubuntu.
- Docker Desktop + WSL2.
- Wazuh 4.14.11.
- Windows 11 Lab Agent.
- Рабочий каталог:
  `~/cyber-labs/03-siem-detection/wazuh-docker/single-node`

Windows Agent:
- Name: WIN11-LAB.
- ID: 001.

### Пользовательские правила

В custom_rules/local_rules.xml:

- 100001 — локальное SSH-правило.
- 100100 — контролируемое Windows test event 101.
- 100110 — корреляция двух событий 100100 за 60 секунд.

### Особенности конфигурации

Исходный файл правил находится в репозитории на хосте.

Активная копия находится в Docker named volume:

`/var/ossec/etc/rules/local_rules.xml`

Автоматической синхронизации нет.

Для активации изменений требуется:
- копирование;
- проверка владельца;
- проверка конфигурации;
- контролируемый перезапуск Manager.

### Важные предостережения

- Не перезапускать Manager без плана проверки и восстановления.
- Ранее analysisd запускался вручную как временное решение.
- Причина первоначальной остановки analysisd пока не установлена.
- Не повторять без причины `wazuh-analysisd -t`: проверка уже выполнялась многократно.
- Не удалять Docker volumes.
- Не переустанавливать и не пере-регистрировать Windows Agent без причины.
- Не удалять ключи.
- Не использовать `git add .`, `git clean`, `git reset` без проверки.
- Не публиковать `.env`, сертификаты, приватные ключи, пароли и токены.

---

# 10. GitHub Portfolio

Репозиторий:

https://github.com/batutitam/cyber-labs

Уже опубликованы:

- HTTP Server Lab.
- Network Traffic Analysis Lab.
- Linux System Log Analysis.
- Authentication Log Analysis.
- Sysmon & PowerShell Network Investigation.

## Стратегия развития портфолио

Не публиковать сырые лабораторные только ради количества.

Каждый серьёзный проект должен демонстрировать самостоятельную инженерную работу.

Структура качественного проекта:

1. Problem Statement.
2. Objective.
3. Lab Environment.
4. Architecture.
5. Hypothesis.
6. Methodology.
7. Implementation.
8. Evidence.
9. Results.
10. False Positive Analysis.
11. Limitations.
12. Conclusions.
13. Reproduction Instructions.

### Stage 3 — Mini SOC Lab

Планируемые артефакты:

- Wazuh Configuration.
- Detection Rules.
- Event Correlation.
- Windows Event Investigation.
- Sigma Rules.
- MITRE ATT&CK Mapping.
- Threat Hunting.
- False Positive Analysis.
- Investigation Workflow.

Оформление и публикация — после завершения основных практических блоков Stage 3.

Полезные результаты сохранять по мере работы.

---

# 11. Правила обучения

1. Сохранять последовательность девяти этапов.
2. Теория небольшими порциями.
3. После каждой теоретической части обязательно практика.
4. Ориентир: 70% практика, 20% разбор, 10% теория.
5. Один шаг или небольшая группа взаимосвязанных шагов за раз.
6. Объяснять новые команды, параметры и ожидаемый результат.
7. Не выдавать готовые решения вместо самостоятельного рассуждения без необходимости.
8. Не считать выполнение команды доказательством понимания.
9. Не считать проверку синтаксиса доказательством работоспособности Detection Logic.
10. Не повторять освоенные темы без причины.
11. При обнаружении пробелов останавливать продвижение и давать дополнительную практику.
12. Не превращать занятия в бесконечное администрирование лаборатории.
13. Разделять подтверждённые факты, гипотезы и неизвестные обстоятельства.
14. Не менять текущую учебную задачу без согласования.
15. По завершении значимых блоков обновлять этот документ.
16. Напоминать о GitHub-портфолио и своевременно оформлять завершённые проекты.

---

# 12. Журнал прогресса

## 2026-12-07

Подтверждено:

- Stage 1 завершён.
- Stage 2 завершён.
- Stage 3 продолжается.
- Wazuh Archives и Alerts работают.
- Событие WAZUH_DETECTION_LAB_01 присутствует в обоих индексах.
- Текущий приоритет — практическое закрепление анализа и корреляции событий.
- Sigma остаётся следующим крупным блоком после контрольного самостоятельного расследования.
- Оформление Mini SOC Lab в GitHub отложено до завершения практической части.
- Принято решение вести постоянный журнал прогресса.

## Шаблон следующего занятия

### YYYY-MM-DD — Название занятия

**Цель:**

**Что сделал самостоятельно:**

**Инструменты и команды:**

**Подтверждённые результаты:**

**Что понял и может объяснить:**

**Ошибки и пробелы:**

**Технические изменения лаборатории:**

**Следующий конкретный шаг:**

**GitHub-артефакт / статус публикации:**

---

# 13. Главное правило продолжения обучения

При переходе в новый чат сначала сверяться с этим файлом и основной стратегической программой.

Не начинать обучение заново.

Не менять последовательность этапов.

Не предлагать повторно уже освоенные занятия без причины.

Продолжать с последней зафиксированной практической точки.

**Наша миссия: сформировать широкопрофильного Cybersecurity Engineer, затем развить специализацию AI Security Engineer.**
