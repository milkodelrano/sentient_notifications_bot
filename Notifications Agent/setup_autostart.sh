#!/bin/bash
# Скрипт для налаштування автоматичного запуску бота

PLIST_FILE="$HOME/Library/LaunchAgents/com.sentient.notifications.bot.plist"
SOURCE_PLIST="/Users/orestkurilo/Downloads/Notifications Agent/com.sentient.notifications.bot.simple.plist"
SERVICE_NAME="gui/$(id -u)/com.sentient.notifications.bot"

echo "🔧 Налаштування автоматичного запуску бота..."

# Створюємо директорію LaunchAgents якщо її немає
mkdir -p "$HOME/Library/LaunchAgents"

# Видаляємо старий сервіс якщо існує
echo "🛑 Видаляю старий сервіс..."
launchctl bootout "$SERVICE_NAME" 2>/dev/null || true
sleep 1

# Копіюємо plist файл
echo "📋 Копіюю конфігурацію..."
cp "$SOURCE_PLIST" "$PLIST_FILE"

# Завантажуємо сервіс
echo "🚀 Завантажую сервіс..."
if launchctl bootstrap gui/$(id -u) "$PLIST_FILE" 2>/dev/null; then
    echo "✅ Сервіс успішно завантажено!"
elif launchctl kickstart -k "$SERVICE_NAME" 2>/dev/null; then
    echo "✅ Сервіс успішно запущено!"
else
    echo "⚠️  Спроба запустити сервіс..."
    launchctl load "$PLIST_FILE" 2>/dev/null || true
fi

sleep 2

# Перевіряємо статус
if launchctl list | grep -q "com.sentient.notifications.bot"; then
    echo ""
    echo "✅ Бот налаштовано для автоматичного запуску!"
    echo ""
    echo "📋 Корисні команди:"
    echo "   Перевірити статус: launchctl list | grep sentient"
    echo "   Переглянути логи: tail -f '$HOME/Library/LaunchAgents/../..$(dirname "$SOURCE_PLIST")/bot.log'"
    echo "   Зупинити бота: launchctl bootout $SERVICE_NAME"
    echo "   Запустити бота: launchctl kickstart -k $SERVICE_NAME"
    echo "   Перезапустити: launchctl bootout $SERVICE_NAME && launchctl bootstrap gui/$(id -u) $PLIST_FILE"
    echo ""
    echo "🔄 Бот автоматично запуститься при перезавантаженні системи"
    echo "🔄 Бот автоматично перезапуститься якщо впаде"
else
    echo "⚠️  Сервіс зареєстровано, але можливо не запустився"
    echo "   Перевірте логи помилок: cat '$SOURCE_PLIST/../bot.error.log'"
fi

