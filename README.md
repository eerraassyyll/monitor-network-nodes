# monitor-network-nodes

# 🚀 YESSIMOV Server Monitor

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Windows%20%2F%20Linux-0078D4?style=for-the-badge&logo=windows&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

Легкий и быстрый Bash-скрипт для мониторинга доступности серверов. Идеально подходит для работы в Windows 10/11 через **WSL** или **Git Bash**.

---

## 🎨 Особенности
- **Информативный вывод**: Большой ASCII-логотип `YESSIMOV`.
- **Цветовая индикация**: Визуальное разделение статусов `[ OK ]` и `[ FAIL ]`.
- **Кроссплатформенность**: Автоматически определяет тип ОС и подбирает нужные флаги для команды `ping`.
- **Гибкость**: Легкое управление списком серверов через файл `servers.txt`.

## 🛠 Установка и запуск

### 1. Клонирование репозитория
```bash
git clone [https://github.com/ваш-логин/yessimov-monitor.git](https://github.com/ваш-логин/yessimov-monitor.git)
cd yessimov-monitor
