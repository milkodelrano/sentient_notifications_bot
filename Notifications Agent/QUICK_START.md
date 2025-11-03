# 🚀 Швидкий старт: Розгортання на Railway

Найпростіший спосіб зробити бота працюючим 24/7 - розгорнути його на Railway.

## Крок 1: Завантажте код на GitHub

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"

# Ініціалізуйте git (якщо ще не зроблено)
git init

# Додайте файли
git add bot.py requirements.txt railway.json Procfile subscriptions.json .gitignore

# Зробіть commit
git commit -m "Deploy bot to cloud"

# Створіть репозиторій на GitHub та додайте remote
# (замініть YOUR_USERNAME та YOUR_REPO на ваші значення)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git branch -M main
git push -u origin main
```

## Крок 2: Створіть акаунт на Railway

1. Зайдіть на [railway.app](https://railway.app)
2. Натисніть **"Login"** та зареєструйтесь через GitHub

## Крок 3: Розгорніть проект

1. Натисніть **"New Project"**
2. Виберіть **"Deploy from GitHub repo"**
3. Виберіть ваш репозиторій
4. Railway автоматично почне розгортання

## Крок 4: Налаштуйте токен

1. У вашому проекті натисніть на сервіс
2. Перейдіть вкладку **"Variables"**
3. Натисніть **"New Variable"**
4. Введіть:
   - **Name:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
5. Натисніть **"Add"**

Railway автоматично перезапустить бота.

## Крок 5: Перевірте роботу

1. Відкрийте Telegram
2. Знайдіть вашого бота
3. Надішліть `/start`
4. Бот має відповісти!

## ✅ Готово!

Тепер ваш бот працює 24/7 навіть коли ноутбук вимкнений!

---

## 📋 Перегляд логів

У Railway Dashboard:
1. Відкрийте ваш проект
2. Натисніть на сервіс
3. Перейдіть в **"Deployments"**
4. Натисніть **"View Logs"**

## 🔄 Оновлення бота

Після змін у коді:

```bash
git add .
git commit -m "Update bot"
git push
```

Railway автоматично перезапустить бота.




