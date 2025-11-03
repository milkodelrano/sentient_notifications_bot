# 🚀 Розгортання на Render.com (БЕЗ Docker)

## ⚠️ Помилка: "failed to read dockerfile"

Render намагається використати Dockerfile, але для Python бота це не потрібно.

## ✅ Рішення 1: Використайте render.yaml (РЕКОМЕНДОВАНО)

Якщо файл `render.yaml` вже в репозиторії:

1. У Render Dashboard
2. Натисніть на ваш сервіс
3. Перейдіть в **"Settings"**
4. Встановіть **"Auto-Deploy"** = `Yes` (якщо ще не встановлено)
5. Натисніть **"Manual Deploy"** → **"Deploy latest commit"**

Render автоматично використає `render.yaml` і ігнорує Dockerfile.

---

## ✅ Рішення 2: Налаштуйте вручну (якщо render.yaml не спрацював)

### Крок 1: Видаліть Dockerfile з репозиторію (тимчасово)

```bash
cd "/Users/orestkurilo/Downloads/Notifications Agent"
git rm --cached Dockerfile
git commit -m "Remove Dockerfile for Render deployment"
git push
```

### Крок 2: Налаштуйте Render як Python Web Service

1. У Render Dashboard натисніть на ваш сервіс
2. Перейдіть в **"Settings"**
3. Змініть налаштування:
   - **Runtime:** `Python 3`
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `python3 bot.py`
4. Переконайтеся що **Dockerfile** не використовується
5. Збережіть зміни
6. Натисніть **"Manual Deploy"** → **"Deploy latest commit"**

---

## ✅ Рішення 3: Створіть новий сервіс (найпростіше)

Якщо вище не спрацювало, створіть новий сервіс:

1. У Render Dashboard натисніть **"New +"**
2. Оберіть **"Web Service"**
3. Підключіть ваш GitHub репозиторій
4. Налаштування:
   - **Name:** `sentient-notifications-bot`
   - **Environment:** `Python 3`
   - **Region:** виберіть найближчий
   - **Branch:** `main`
   - **Root Directory:** залиште пустим
   - **Runtime:** `Python 3`
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `python3 bot.py`
5. Прокрутіть вниз до **"Environment Variables"**
6. Натисніть **"Add Environment Variable"**:
   - **Key:** `BOT_TOKEN`
   - **Value:** `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
7. Натисніть **"Create Web Service"**

---

## 📋 Правильні налаштування для Render

**Build Command:**
```
pip install -r requirements.txt
```

**Start Command:**
```
python3 bot.py
```

**Environment Variables:**
- `BOT_TOKEN` = `8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA`
- `PYTHONUNBUFFERED` = `1` (опціонально, для кращих логів)

---

## 🔍 Перевірка

Після розгортання:
1. Перейдіть в **"Logs"** у вашому сервісі
2. Має з'явитися: `Bot is starting...` та `Application started`
3. Відкрийте Telegram і надішліть `/start` боту

---

## ⚠️ Важливо

- Render **НЕ** потрібен Dockerfile для Python проектів
- Використовуйте **Web Service**, не **Docker**
- Переконайтеся що **Build Command** та **Start Command** встановлені правильно

---

## 🆘 Якщо все ще не працює

Переконайтеся що:
1. Файл `requirements.txt` є в репозиторії
2. Файл `bot.py` є в корені репозиторію
3. Змінна `BOT_TOKEN` встановлена правильно
4. Перевірте логи на помилки

