# 🌐 Розгортання бота на хмарному сервісі

Щоб бот працював 24/7 навіть коли ваш ноутбук вимкнений, потрібно розгорнути його на хмарному сервісі.

## ⚠️ Важливо: Безпека

Перед розгортанням **обов'язково** налаштуйте змінну оточення `BOT_TOKEN` на хмарному сервісі, щоб не зберігати токен у коді!

---

## 🚀 Варіант 1: Railway (РЕКОМЕНДОВАНО - найпростіше)

Railway - це простий і безкоштовний сервіс з генеральним планом.

### Крок 1: Підготовка

1. Створіть GitHub репозиторій (або використайте існуючий)
2. Завантажте файли бота до репозиторію:
   ```bash
   git init
   git add bot.py requirements.txt railway.json Procfile subscriptions.json
   git commit -m "Initial commit"
   git remote add origin <ваш-github-repo-url>
   git push -u origin main
   ```

### Крок 2: Розгортання на Railway

1. Зайдіть на [railway.app](https://railway.app) і зареєструйтеся
2. Натисніть **"New Project"**
3. Виберіть **"Deploy from GitHub repo"**
4. Виберіть ваш репозиторій
5. Railway автоматично визначить проект і почне розгортання

### Крок 3: Налаштування змінної оточення

1. У вашому проекті на Railway натисніть на сервіс
2. Перейдіть в **"Variables"** (Змінні)
3. Додайте змінну:
   - **Name:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
4. Натисніть **"Add"**

### Крок 4: Перезапуск

Railway автоматично перезапустить бота після додавання змінної.

✅ **Готово!** Бот працює 24/7 на Railway!

---

## 🌟 Варіант 2: Heroku

### Крок 1: Встановіть Heroku CLI

```bash
# macOS
brew tap heroku/brew && brew install heroku

# Або завантажте з heroku.com
```

### Крок 2: Авторизація

```bash
heroku login
```

### Крок 3: Створіть проект

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
heroku create sentient-notifications-bot
```

### Крок 4: Налаштуйте змінну оточення

```bash
heroku config:set BOT_TOKEN=8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA
```

### Крок 5: Розгорніть

```bash
git init
git add .
git commit -m "Deploy to Heroku"
git push heroku main
```

⚠️ **Примітка:** Heroku закрив безкоштовний план, тому потрібна оплата.

---

## 🐳 Варіант 3: VPS з Docker

Якщо у вас є VPS (DigitalOcean, AWS, Linode тощо):

### Крок 1: Встановіть Docker на VPS

```bash
# Ubuntu/Debian
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
```

### Крок 2: Створіть docker-compose.yml

```bash
cat > docker-compose.yml << EOF
version: '3.8'
services:
  bot:
    build: .
    restart: unless-stopped
    environment:
      - BOT_TOKEN=8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA
    volumes:
      - ./subscriptions.json:/app/subscriptions.json
EOF
```

### Крок 3: Завантажте файли на VPS

```bash
# З вашого комп'ютера
scp -r bot.py requirements.txt Dockerfile subscriptions.json docker-compose.yml user@your-vps:/opt/telegram-bot/
```

### Крок 4: Запустіть на VPS

```bash
# На VPS
cd /opt/telegram-bot
docker-compose up -d
```

### Крок 5: Перевірка

```bash
docker-compose logs -f bot
```

---

## 🆓 Варіант 4: Render.com (Безкоштовний)

### Крок 1: Зареєструйтеся на [render.com](https://render.com)

### Крок 2: Створіть новий Web Service

1. Підключіть GitHub репозиторій
2. Налаштування:
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `python3 bot.py`
   - **Environment:** Python 3

### Крок 3: Додайте змінну оточення

- **Key:** `BOT_TOKEN`
- **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`

### Крок 4: Запустіть

Render автоматично розгорне бота.

---

## 📋 Перевірка роботи

Після розгортання:

1. Відкрийте Telegram і знайдіть вашого бота
2. Надішліть команду `/start`
3. Перевірте логи на платформі:
   - **Railway:** Dashboard → Deployments → View Logs
   - **Heroku:** `heroku logs --tail`
   - **Docker:** `docker-compose logs -f`
   - **Render:** Dashboard → Logs

---

## 🔄 Оновлення бота

Після внесення змін у код:

```bash
git add .
git commit -m "Update bot"
git push
```

Платформа автоматично перезапустить бота з новим кодом.

---

## 💡 Рекомендації

1. **Railway** - найпростіше для початківців, безкоштовний генеральний план
2. **Render** - також безкоштовний, простіше ніж Heroku
3. **VPS + Docker** - найбільш гнучкий варіант, але потребує налаштування
4. **Heroku** - платний, але надійний

---

## 🆘 Вирішення проблем

### Бот не відповідає

1. Перевірте логи на платформі
2. Переконайтеся, що змінна `BOT_TOKEN` встановлена правильно
3. Перевірте, що файл `subscriptions.json` існує (може бути порожнім `{}`)

### Помилка "Module not found"

Додайте всі залежності до `requirements.txt`:
```bash
pip freeze > requirements.txt
```

### Бот падає після запуску

Перевірте логи та переконайтеся, що токен валідний.

---

## 📞 Підтримка

Якщо виникли проблеми - перевірте логи на вашей платформі розгортання.




