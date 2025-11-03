# ⚡ ШВИДКЕ РОЗГОРТАННЯ БОТА НА ХМАРІ

Щоб бот працював 24/7 БЕЗ включення ноутбука, потрібно розгорнути його на хмарному сервісі.

## 🎯 Найшвидший спосіб (5 хвилин)

### Крок 1: Підготуйте код (30 секунд)

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
bash deploy_to_cloud.sh
```

Скрипт автоматично:
- Перевірить git репозиторій
- Завантажить код на GitHub

### Крок 2: Створіть GitHub репозиторій (якщо ще немає)

1. Зайдіть на https://github.com/new
2. Назва: `sentient-notifications-bot` (або будь-яка)
3. Натисніть **"Create repository"**
4. **НЕ** додавайте README, .gitignore або license
5. Виконайте команди, які GitHub покаже:

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
git remote add origin https://github.com/ВАШ_USERNAME/ВАШ_REPO.git
bash deploy_to_cloud.sh
```

### Крок 3: Розгорніть на Railway (2 хвилини)

1. **Зайдіть на https://railway.app**
2. Натисніть **"Login"** → виберіть **"Login with GitHub"**
3. Натисніть **"New Project"**
4. Виберіть **"Deploy from GitHub repo"**
5. Виберіть ваш репозиторій з ботом
6. Railway автоматично почне розгортання (30-60 секунд)

### Крок 4: Налаштуйте токен (1 хвилина)

1. У Railway Dashboard натисніть на ваш проект
2. Натисніть на сервіс (буде назва типу "web" або назва репозиторію)
3. Перейдіть на вкладку **"Variables"**
4. Натисніть **"New Variable"**
5. Введіть:
   - **Name:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
6. Натисніть **"Add"**

Railway автоматично перезапустить бота з новим токеном.

### Крок 5: Перевірте (30 секунд)

1. Відкрийте Telegram
2. Знайдіть вашого бота
3. Надішліть `/start`
4. Бот має відповісти! ✅

---

## ✅ ГОТОВО!

Тепер ваш бот працює **24/7 навіть коли ноутбук вимкнений!**

---

## 📊 Перегляд логів

У Railway Dashboard:
- Відкрийте проект → сервіс → **"Deployments"** → **"View Logs"**

## 🔄 Оновлення бота

Після змін у коді:

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
git add .
git commit -m "Update"
git push
```

Railway автоматично оновить бота!

---

## 💰 Скільки це коштує?

**Railway має БЕЗКОШТОВНИЙ план:**
- $5 кредитів щомісяця
- Достатньо для бота Telegram
- Якщо витратите $5 - можна перейти на платний або використати інший сервіс

**Альтернативи:**
- **Render.com** - повністю безкоштовний для ботів
- **Fly.io** - безкоштовний план
- **VPS** (DigitalOcean, Linode) - від $5/місяць

---

## 🆘 Проблеми?

### Бот не відповідає
- Перевірте логи в Railway
- Переконайтеся що `BOT_TOKEN` встановлено правильно

### Railway просить оплату
- Використайте Render.com (безкоштовний)
- Або Fly.io (безкоштовний)

### Помилка розгортання
- Перевірте що `bot.py`, `requirements.txt`, `Procfile` є в репозиторії
- Перевірте логи в Railway

---

## 📞 Потрібна допомога?

Всі деталі в файлі `DEPLOY.md`




