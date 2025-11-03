#!/bin/bash
# Скрипт для зупинки бота

PLIST_FILE="$HOME/Library/LaunchAgents/com.sentient.notifications.bot.plist"
SERVICE_NAME="gui/$(id -u)/com.sentient.notifications.bot"

if [ -f "$PLIST_FILE" ]; then
    launchctl bootout "$SERVICE_NAME" 2>/dev/null
    echo "✅ Бот зупинено!"
else
    echo "⚠️  Сервіс не знайдено"
fi

