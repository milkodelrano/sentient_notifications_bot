FROM python:3.9-slim

WORKDIR /app

# Копіюємо файли залежностей
COPY requirements.txt .

# Встановлюємо залежності
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо код бота
COPY bot.py .
COPY subscriptions.json* ./

# Створюємо користувача для безпеки
RUN useradd -m -u 1000 botuser && chown -R botuser:botuser /app
USER botuser

# Запускаємо бота
CMD ["python3", "bot.py"]




