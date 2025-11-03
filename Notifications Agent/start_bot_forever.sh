#!/bin/bash
# Скрипт для постійної роботи бота з автоматичним перезапуском

BOT_DIR="/Users/orestkurilo/Downloads/Notifications Agent"
PID_FILE="$BOT_DIR/bot.pid"
LOG_FILE="$BOT_DIR/bot.log"
ERROR_LOG="$BOT_DIR/bot.error.log"

cd "$BOT_DIR"

# Функція для запуску бота
start_bot() {
    # Зупиняємо попередній процес якщо є
    if [ -f "$PID_FILE" ]; then
        OLD_PID=$(cat "$PID_FILE")
        if ps -p "$OLD_PID" > /dev/null 2>&1; then
            kill "$OLD_PID" 2>/dev/null
            sleep 1
        fi
        rm -f "$PID_FILE"
    fi
    
    # Зупиняємо всі інші процеси бота
    pkill -f "python.*bot.py" 2>/dev/null
    sleep 1
    
    echo "$(date): Запускаю бота..." >> "$LOG_FILE"
    nohup /Library/Developer/CommandLineTools/usr/bin/python3 bot.py >> "$LOG_FILE" 2>> "$ERROR_LOG" &
    BOT_PID=$!
    echo $BOT_PID > "$PID_FILE"
    echo "$(date): Бот запущено (PID: $BOT_PID)" >> "$LOG_FILE"
}

# Головний цикл з перезапуском
while true; do
    start_bot
    
    # Чекаємо поки процес працює
    while ps -p $(cat "$PID_FILE" 2>/dev/null) > /dev/null 2>&1; do
        sleep 5
    done
    
    # Якщо процес впав, чекаємо перед перезапуском
    echo "$(date): Бот впав, перезапускаю через 5 секунд..." >> "$LOG_FILE"
    sleep 5
done




