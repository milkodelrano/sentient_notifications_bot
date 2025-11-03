# Автоматичний запуск бота

Бот налаштовано для автоматичного запуску через macOS launchd.

## Статус

Бот має автоматично запускатися:
- ✅ При завантаженні системи
- ✅ Після перезавантаження комп'ютера
- ✅ Автоматично перезапускатися якщо впаде

## Керування ботом

### Перевірити статус
```bash
launchctl list | grep sentient
```

### Переглянути логи
```bash
# Логи бота
tail -f "/Users/orestkurilo/Downloads/Notifications Agent/bot.log"

# Логи помилок бота
tail -f "/Users/orestkurilo/Downloads/Notifications Agent/bot.error.log"

# Логи сервісу
tail -f "/Users/orestkurilo/Downloads/Notifications Agent/service.log"
```

### Зупинити бота
```bash
launchctl bootout gui/$(id -u)/com.sentient.notifications.bot
```

### Запустити бота
```bash
launchctl kickstart -k gui/$(id -u)/com.sentient.notifications.bot
```

### Перезапустити бота
```bash
launchctl bootout gui/$(id -u)/com.sentient.notifications.bot
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.sentient.notifications.bot.plist
```

### Переустановити автозапуск
```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
bash setup_autostart.sh
```

## Мануальний запуск (якщо потрібно)

Якщо сервіс не працює, можна запустити бота вручну:
```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
nohup python3 bot.py > bot.log 2> bot.error.log &
```

## Важливо

- Бот працює тільки коли комп'ютер включений
- Якщо комп'ютер вимкнений, бот не може працювати
- Бот автоматично запуститься коли ви увімкнете комп'ютер
- Бот буде працювати навіть якщо ви закриєте термінал або вийдете з системи




