#!/bin/bash
# Скрипт для запуску бота як сервісу

PLIST_FILE="$HOME/Library/LaunchAgents/com.sentient.notifications.bot.plist"
SOURCE_PLIST="/Users/orestkurilo/Downloads/Notifications Agent/com.sentient.notifications.bot.plist"
SERVICE_NAME="gui/$(id -u)/com.sentient.notifications.bot"

# Створюємо директорію LaunchAgents якщо її немає
mkdir -p "$HOME/Library/LaunchAgents"

# Копіюємо plist файл
cp "$SOURCE_PLIST" "$PLIST_FILE"

# Видаляємо старий сервіс якщо існує
launchctl bootout "$SERVICE_NAME" 2>/dev/null || true

# Завантажуємо сервіс
launchctl bootstrap gui/$(id -u) "$PLIST_FILE" 2>/dev/null || launchctl kickstart -k "$SERVICE_NAME"

echo "✅ Бот запущено як сервіс!"
echo "Перевірити статус: launchctl list | grep sentient"
echo "Переглянути логи: tail -f /Users/orestkurilo/Downloads/Notifications\ Agent/bot.log"
echo "Зупинити бота: launchctl bootout gui/\$(id -u)/com.sentient.notifications.bot"
echo "Запустити бота: launchctl bootstrap gui/\$(id -u) ~/Library/LaunchAgents/com.sentient.notifications.bot.plist"

