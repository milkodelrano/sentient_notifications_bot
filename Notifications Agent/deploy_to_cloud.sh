#!/bin/bash
# Автоматичний скрипт для розгортання бота на хмарному сервісі

echo "🚀 Підготовка до розгортання бота на хмарі..."
echo ""

BOT_DIR="/Users/orestkurilo/Downloads/Notifications Agent"
cd "$BOT_DIR"

# Перевірка чи існує git репозиторій
if [ ! -d ".git" ]; then
    echo "📦 Ініціалізація Git репозиторію..."
    git init
    git branch -M main
fi

# Перевірка чи є remote
if ! git remote | grep -q "origin"; then
    echo ""
    echo "⚠️  Git remote не налаштовано!"
    echo ""
    echo "Щоб продовжити, виконайте наступні кроки:"
    echo ""
    echo "1. Створіть новий репозиторій на GitHub:"
    echo "   https://github.com/new"
    echo ""
    echo "2. Після створення, виконайте:"
    echo "   cd '$BOT_DIR'"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
    echo "   bash deploy_to_cloud.sh"
    echo ""
    exit 1
fi

# Додаємо всі необхідні файли
echo "📝 Додаю файли до Git..."
git add bot.py requirements.txt Procfile railway.json docker-compose.yml Dockerfile .gitignore subscriptions.json 2>/dev/null

# Перевірка чи є зміни
if git diff --cached --quiet; then
    echo "✅ Немає нових змін для коміту"
else
    echo "💾 Створюю commit..."
    git commit -m "Deploy bot to cloud - $(date '+%Y-%m-%d %H:%M:%S')" || echo "⚠️  Помилка створення commit"
fi

# Перевірка чи є зміни для push
LOCAL=$(git rev-parse @ 2>/dev/null)
REMOTE=$(git rev-parse @{u} 2>/dev/null 2>&1)

if [ "$LOCAL" != "$REMOTE" ] || [ ! "$REMOTE" ]; then
    echo ""
    echo "📤 Завантажую на GitHub..."
    echo "   (Можливо потрібно буде ввести credentials)"
    git push -u origin main || {
        echo ""
        echo "⚠️  Помилка завантаження на GitHub"
        echo "   Переконайтеся що:"
        echo "   1. Ви залогінені в GitHub"
        echo "   2. Remote URL вказано правильно"
        echo "   3. У вас є права на запис у репозиторій"
        exit 1
    }
else
    echo "✅ Всі зміни вже завантажені на GitHub"
fi

echo ""
echo "✅ Код завантажено на GitHub!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 НАСТУПНІ КРОКИ ДЛЯ РОЗГОРТАННЯ НА RAILWAY:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1. Зайдіть на https://railway.app"
echo ""
echo "2. Натисніть 'Login' та зареєструйтесь через GitHub"
echo ""
echo "3. Натисніть 'New Project' → 'Deploy from GitHub repo'"
echo ""
echo "4. Виберіть ваш репозиторій з ботом"
echo ""
echo "5. Railway автоматично почне розгортання"
echo ""
echo "6. Після розгортання, натисніть на ваш проект → 'Variables'"
echo ""
echo "7. Додайте змінну:"
echo "   Name:  BOT_TOKEN"
echo "   Value: 8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA"
echo ""
echo "8. Railway автоматично перезапустить бота"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🎉 Після цього ваш бот буде працювати 24/7!"
echo ""




