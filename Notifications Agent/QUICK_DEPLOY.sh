#!/bin/bash
# Швидкий скрипт для розгортання бота на хмарі

clear
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║   РОЗГОРТАННЯ ТЕЛЕГРАМ БОТА НА ХМАРІ                        ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

BOT_DIR="/Users/orestkurilo/Downloads/Notifications Agent"
cd "$BOT_DIR" || exit 1

# Перевірка Git
if [ ! -d ".git" ]; then
    echo "📦 Ініціалізація Git..."
    git init
    git branch -M main
fi

# Додаємо всі файли
echo "📝 Додаю файли..."
git add -A
git commit -m "Prepare for cloud deployment" >/dev/null 2>&1

# Перевірка remote
if ! git remote | grep -q "origin"; then
    echo ""
    echo "⚠️  GitHub репозиторій не налаштовано!"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "📋 ЩОБ ПРОДОВЖИТИ:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "1. Створіть репозиторій на GitHub:"
    echo "   👉 https://github.com/new"
    echo ""
    echo "   Назва: sentient-notifications-bot"
    echo "   НЕ додавайте README, .gitignore, license"
    echo ""
    echo "2. Після створення, скопіюйте URL і виконайте:"
    echo ""
    echo "   git remote add origin https://github.com/ВАШ_USERNAME/sentient-notifications-bot.git"
    echo "   git push -u origin main"
    echo ""
    echo "3. Потім зайдіть на Railway:"
    echo "   👉 https://railway.app"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    exit 0
fi

# Завантаження на GitHub
echo "📤 Завантажую на GitHub..."
if git push -u origin main 2>&1; then
    echo ""
    echo "✅ Код завантажено на GitHub!"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "📋 НАСТУПНІ КРОКИ:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "1. Зайдіть на Railway:"
    echo "   👉 https://railway.app"
    echo ""
    echo "2. Login with GitHub"
    echo ""
    echo "3. New Project → Deploy from GitHub repo"
    echo ""
    echo "4. Виберіть: sentient-notifications-bot"
    echo ""
    echo "5. Додайте змінну BOT_TOKEN:"
    echo "   Railway → Variables → New Variable"
    echo "   Name:  BOT_TOKEN"
    echo "   Value: 8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA"
    echo ""
    echo "✅ Готово! Бот працює 24/7!"
    echo ""
else
    echo ""
    echo "❌ Помилка завантаження на GitHub"
    echo ""
    echo "Можливі причини:"
    echo "  - Не залогінені в GitHub"
    echo "  - Неправильний URL remote"
    echo "  - Немає прав на репозиторій"
    echo ""
    echo "Рішення:"
    echo "  git remote -v  # перевірити remote"
    echo "  git remote set-url origin <правильний_url>  # змінити URL"
fi

