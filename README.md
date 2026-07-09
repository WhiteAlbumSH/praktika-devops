# Backup Bot

Автоматический бэкап-бот с уведомлениями в Telegram.

## Функции

- Создание бэкапа указанной папки в архив `.tar.gz`.
- Ротация архивов (хранит только последние 5).
- Проверка свободного места на диске.
- Уведомления в Telegram об успехе или ошибке.
- Логирование всех действий.
- Запуск в Docker-контейнере.

## Установка и запуск

### 1. Клонировать репозиторий

```bash
git clone https://github.com/WhiteAlbumSH/devops-scripts.git
cd devops-scripts
2. Собрать Docker-образ
bash
docker build -t backup-bot .
3. Запустить контейнер
Без аргументов (создаст папку default_backup в текущей директории):

bash
docker run --rm backup-bot
С аргументом (бэкап указанной папки):

bash
docker run --rm backup-bot /path/to/folder
4. Запуск с Telegram-уведомлениями
Убедись, что в скрипте указаны правильные TOKEN и CHAT_ID.

Пример вывода
После успешного выполнения в Telegram придёт сообщение:

text
✅ Бэкап создан: /backup_2025-07-08_15-30.tar.gz (размер: 2048 байт)
В логах (logs.log) появится:

text
2025-07-08 15:30:00 - Папка создана: /backup
2025-07-08 15:30:05 - Архив создан
2025-07-08 15:30:05 - Ротация выполнена
2025-07-08 15:30:05 - Скрипт завершён успешно
Требования
Docker (или Bash + tar + curl для локального запуска).

Telegram-бот с токеном.

Автор
WhiteAlbumSH

text

---

### Шаг 2. Закоммитить и запушить

```bash
git add README.md deploy_backup.sh Dockerfile
git commit -m "feat: add backup bot with Docker and Telegram notifications"
git push
