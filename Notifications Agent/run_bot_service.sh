#!/bin/bash
# Скрипт для запуску бота як фонового процесу
# Цей скрипт запускає бота у фоновому режимі з автоматичним перезапуском

BOT_DIR="/Users/orestkurilo/Downloads/Notifications Agent"
PID_FILE="$BOT_DIR/bot.pid"
LOG_FILE="$BOT_DIR/bot.log"
ERROR_LOG="$BOT_DIR/bot.error.log"

cd "$BOT_DIR"

# Функція для перевірки чи бот вже запущений
check_bot_running() {
    if [ -f "$PID_FILE" ]; then
        PID=$(cat "$PID_FILE")
        if ps -p "$PID" > /dev/null 2>&1; then
            return 0  # Бот вже працює
        else
            rm -f "$PID_FILE"
        fi
    fi
    return 1  # Бот не працює
}

# Функція для запуску бота
start_bot() {
    if check_bot_running; then
        echo "⚠️  Бот вже працює (PID: $(cat $PID_FILE))"
        return 1
    fi
    
    echo "🚀 Запускаю бота..."
    nohup python3 bot.py >> "$LOG_FILE" 2>> "$ERROR_LOG" &
    BOT_PID=$!
    echo $BOT_PID > "$PID_FILE"
    echo "✅ Бот запущено (PID: $BOT_PID)"
    echo "📋 Логи: tail -f $LOG_FILE"
    return 0
}

# Функція для зупинки бота
stop_bot() {
    if [ -f "$PID_FILE" ]; then
        PID=$(cat "$PID_FILE")
        if ps -p "$PID" > /dev/null 2>&1; then
            kill "$PID" 2>/dev/null
            sleep 1
            if ps -p "$PID" > /dev/null 2>&1; then
                kill -9 "$PID" 2>/dev/null
            fi
            echo "✅ Бот зупинено"
        else
            echo "⚠️  Процес не знайдено"
        fi
        rm -f "$PID_FILE"
    else
        echo "⚠️  PID файл не знайдено"
    fi
}

# Функція для перевірки статусу
status_bot() {
    if check_bot_running; then
        PID=$(cat "$PID_FILE")
        echo "✅ Бот працює (PID: $PID)"
        return 0
    else
        echo "❌ Бот не працює"
        return 1
    fi
}

# Обробка аргументів командного рядка
case "$1" in
    start)
        start_bot
        ;;
    stop)
        stop_bot
        ;;
    restart)
        stop_bot
        sleep 1
        start_bot
        ;;
    status)
        status_bot
        ;;
    *)
        echo "Використання: $0 {start|stop|restart|status}"
        exit 1
        ;;
esac

exit $?






