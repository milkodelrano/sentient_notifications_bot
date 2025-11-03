# 🚀 РОЗГОРТАННЯ БОТА НА ХМАРІ - ПОКРОКОВА ІНСТРУКЦІЯ

## 📋 Що потрібно зробити (≈10 хвилин)

Щоб бот працював 24/7 без вашого ноутбука, потрібно завантажити його на хмарний сервіс.

---

## 🎯 ВАРІАНТ 1: Railway (Найпростіший - РЕКОМЕНДОВАНО)

### Крок 1: Підготуйте код на GitHub (3 хвилини)

#### 1.1. Створіть репозиторій на GitHub

1. Зайдіть на **https://github.com/new**
2. **Repository name:** `sentient-notifications-bot`
3. **Public** або **Private** - на ваш вибір
4. ❌ **НЕ** ставте галочки на:
   - ☐ Add a README file
   - ☐ Add .gitignore
   - ☐ Choose a license
5. Натисніть **"Create repository"**

#### 1.2. Завантажте код на GitHub

Відкрийте термінал на вашому комп'ютері і виконайте:

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"

# Додайте всі файли
git add .

# Зробіть commit
git commit -m "Prepare for cloud deployment"

# Додайте remote (ЗАМІНІТЬ YOUR_USERNAME на ваш GitHub username!)
git remote add origin https://github.com/YOUR_USERNAME/sentient-notifications-bot.git

# Завантажте код
git push -u origin main
```

**Важливо:** Замініть `YOUR_USERNAME` на ваш реальний GitHub username!

Якщо Git запитає логін/пароль:
- Використайте GitHub Personal Access Token (Settings → Developer settings → Personal access tokens)
- Або використайте GitHub CLI: `gh auth login`

### Крок 2: Розгорніть на Railway (2 хвилини)

1. Зайдіть на **https://railway.app**
2. Натисніть **"Login"** або **"Start a New Project"**
3. Оберіть **"Login with GitHub"**
4. Дозвольте Railway доступ до вашого GitHub акаунту
5. Натисніть **"New Project"**
6. Оберіть **"Deploy from GitHub repo"**
7. Виберіть репозиторій `sentient-notifications-bot`
8. Railway автоматично почне розгортання (30-60 секунд)

**Дочекайтесь поки з'явиться ✅ "Deploy successful"**

### Крок 3: Налаштуйте змінну BOT_TOKEN (1 хвилина)

1. У Railway Dashboard натисніть на ваш проект
2. Натисніть на сервіс (буде назва типу ваш репозиторій)
3. Перейдіть на вкладку **"Variables"**
4. Натисніть **"New Variable"** або **"+ Add Variable"**
5. Заповніть:
   - **Variable Name:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
6. Натисніть **"Add"** або **"Save"**

Railway автоматично перезапустить бота через 10-30 секунд.

### Крок 4: Перевірте роботу (30 секунд)

1. Відкрийте Telegram
2. Знайдіть вашого бота
3. Надішліть команду `/start`
4. Бот має відповісти! ✅

**Якщо бот не відповідає:**
- Перевірте логи: Railway → проект → сервіс → **"Deployments"** → **"View Logs"**
- Переконайтеся що змінна `BOT_TOKEN` встановлена правильно

---

## 🌟 ВАРІАНТ 2: Render.com (Повністю безкоштовний)

Якщо Railway не підходить або ви хочете повністю безкоштовний варіант:

### Крок 1: Підготуйте код на GitHub (такий самий як вище)

### Крок 2: Розгорніть на Render (3 хвилини)

1. Зайдіть на **https://render.com**
2. Натисніть **"Get Started for Free"**
3. Оберіть **"Sign up with GitHub"**
4. Дозвольте Render доступ до GitHub
5. Натисніть **"New +"** → **"Web Service"**
6. Підключіть ваш GitHub репозиторій `sentient-notifications-bot`
7. Заповніть налаштування:
   - **Name:** `sentient-notifications-bot`
   - **Region:** виберіть найближчий (Europe або US)
   - **Branch:** `main`
   - **Runtime:** `Python 3`
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `python3 bot.py`
8. Натисніть **"Add Environment Variable"**:
   - **Key:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
9. Натисніть **"Create Web Service"**

Render автоматично почне розгортання (1-2 хвилини).

---

## ✅ ПІСЛЯ РОЗГОРТАННЯ

### Що отримуєте:

✅ Бот працює **24/7 навіть коли ноутбук вимкнений**  
✅ Бот автоматично перезапускається якщо впаде  
✅ Доступ до логів через веб-інтерфейс  
✅ Автоматичне оновлення при `git push`

### Оновлення бота в майбутньому:

Після змін у коді просто:

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
git add .
git commit -m "Оновлення"
git push
```

Платформа автоматично оновить бота!

### Перегляд логів:

- **Railway:** Dashboard → проект → сервіс → **"Deployments"** → **"View Logs"**
- **Render:** Dashboard → сервіс → **"Logs"**

---

## 💰 Вартість

### Railway:
- $5 безкоштовних кредитів щомісяця
- Достатньо для Telegram бота
- Якщо витратите кредити - можна оновити до платного ($5-10/місяць)

### Render:
- Повністю безкоштовний для ботів
- Може "засинати" після 15 хвилин неактивності (але прокидається при запиті)
- Для постійної роботи рекомендую Railway

---

## 🆘 Якщо щось не працює

### Помилка "Error creating build plan"

**Рішення:** Переконайтеся що файли є в репозиторії:
- `bot.py`
- `requirements.txt`
- `Procfile`
- `railway.json` (для Railway)

### Бот не відповідає

1. Перевірте логи на платформі
2. Переконайтеся що `BOT_TOKEN` встановлено правильно
3. Перевірте що бот не заблокований в Telegram

### Помилка завантаження на GitHub

- Перевірте що ви залогінені в GitHub
- Використайте GitHub Personal Access Token замість паролю
- Або використайте GitHub CLI: `gh auth login`

---

## 📞 Додаткова допомога

Детальні інструкції:
- `DEPLOY.md` - повний гайд для всіх платформ
- `QUICK_START.md` - швидкий старт
- `SHVIDKO_ROZGORTANNYA.md` - альтернативний гайд

