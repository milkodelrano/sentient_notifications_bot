#!/bin/bash
# Автоматичний запуск бота при вході в систему
# Цей скрипт потрібно додати до Login Items через System Settings

BOT_DIR="/Users/orestkurilo/Downloads/Notifications Agent"
cd "$BOT_DIR"

# Зупиняємо попередні процеси
pkill -f "python.*bot.py" 2>/dev/null
sleep 1

# Запускаємо бота у фоновому режимі
nohup /Library/Developer/CommandLineTools/usr/bin/python3 bot.py >> bot.log 2>> bot.error.log &
echo $! > bot.pid

echo "✅ Бот запущено (PID: $(cat bot.pid))"
echo "📋 Логи: tail -f $BOT_DIR/bot.log"




