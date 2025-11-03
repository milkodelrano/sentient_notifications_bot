import logging
import json
import os
from dotenv import load_dotenv
from datetime import datetime
from pathlib import Path
from telegram import Update, BotCommand, ReplyKeyboardMarkup, KeyboardButton
from telegram.ext import Application, CommandHandler, ContextTypes, MessageHandler, filters

# Налаштування логування
logging.basicConfig(
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    level=logging.INFO
)
logger = logging.getLogger(__name__)

# Load environment variables from .env if present (local/dev convenience)
load_dotenv()

# Токен бота (з змінної оточення або fallback до старого значення для сумісності)
BOT_TOKEN = os.getenv("BOT_TOKEN", "8462907737:AAHTOBa_fDmqsE_TvEONBqmAC7yzgLK-4dA")

# Текст опису бота
BOT_DESCRIPTION = "Sentient Notifications Agent it's a bot that helps you receive Notifications to important events at Sentient and don't miss them."

# Шлях до файлу з підписками
SUBSCRIPTIONS_FILE = Path(__file__).parent / "subscriptions.json"
# In-memory cache for quick and consistent subscription checks
SUBSCRIBED_USER_IDS = set()


def load_subscriptions() -> dict:
    """Завантажує підписки з файлу"""
    if SUBSCRIPTIONS_FILE.exists():
        try:
            with open(SUBSCRIPTIONS_FILE, 'r', encoding='utf-8') as f:
                data = json.load(f)
                # hydrate in-memory cache
                try:
                    SUBSCRIBED_USER_IDS.clear()
                    for user_id_str in data.keys():
                        SUBSCRIBED_USER_IDS.add(int(user_id_str))
                except Exception as e:
                    logger.error(f"Error hydrating in-memory subscriptions: {e}")
                return data
        except (json.JSONDecodeError, IOError) as e:
            logger.error(f"Error loading subscriptions: {e}")
            return {}
    return {}


def save_subscriptions(subscriptions: dict) -> None:
    """Зберігає підписки в файл"""
    try:
        with open(SUBSCRIPTIONS_FILE, 'w', encoding='utf-8') as f:
            json.dump(subscriptions, f, ensure_ascii=False, indent=2)
    except IOError as e:
        logger.error(f"Error saving subscriptions: {e}")


def is_subscribed(user_id: int) -> bool:
    """Перевіряє, чи підписаний користувач"""
    # First check in-memory cache for consistency on repeated presses
    if user_id in SUBSCRIBED_USER_IDS:
        return True
    # Fallback to disk (e.g., after restart)
    subscriptions = load_subscriptions()
    return str(user_id) in subscriptions


def add_subscription(user_id: int, username: str = None, first_name: str = None) -> None:
    """Додає підписку користувача"""
    subscriptions = load_subscriptions()
    # If already present, keep existing record but ensure cache is updated
    if str(user_id) not in subscriptions:
        subscriptions[str(user_id)] = {
        "user_id": user_id,
        "username": username,
        "first_name": first_name,
        "subscribed_at": datetime.now().isoformat()
        }
        logger.info(f"New subscription added: user_id={user_id}, username={username}, first_name={first_name}")
    # Update persistence and in-memory cache
    save_subscriptions(subscriptions)
    SUBSCRIBED_USER_IDS.add(user_id)


async def start(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    """Обробник команди /start - привітання з головним меню"""
    start_text = (
        "Hey, it's Sentient Notification Agent bot, that reminds and notifies you about the start of important events on the Sentient server so that you don't miss anything important on your journey in Sentient ☺️\n\n"
        "To subscribe to notifications, simply click the \"Subscribe\" button below."
    )
    
    # Створюємо головне меню з кнопкою Subscribe
    keyboard = [[KeyboardButton("Subscribe")]]
    reply_markup = ReplyKeyboardMarkup(keyboard, resize_keyboard=True, one_time_keyboard=False)
    
    await update.message.reply_text(start_text, reply_markup=reply_markup)


async def subscribe_handler(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    """Обробник натискання кнопки Subscribe з головного меню"""
    user_id = update.effective_user.id
    username = update.effective_user.username
    first_name = update.effective_user.first_name
    
    if is_subscribed(user_id):
        # Користувач вже підписаний
        await update.message.reply_text("ℹ️ You are already subscribed to notifications!")
    else:
        # Нова підписка
        add_subscription(user_id, username, first_name)
        await update.message.reply_text("✅ You have successfully subscribed to notifications!")


async def broadcast_message(application: Application, message: str) -> None:
    """Відправляє повідомлення всім підписаним користувачам"""
    subscriptions = load_subscriptions()
    bot = application.bot
    sent_count = 0
    failed_count = 0
    
    for user_id_str, user_data in subscriptions.items():
        try:
            user_id = int(user_id_str)
            await bot.send_message(chat_id=user_id, text=message, parse_mode="HTML")
            sent_count += 1
            logger.info(f"Message sent to user_id={user_id}")
        except Exception as e:
            failed_count += 1
            logger.error(f"Failed to send message to user_id={user_id_str}: {e}")
    
    logger.info(f"Broadcast completed: {sent_count} sent, {failed_count} failed")


async def broadcast_command(update: Update, context: ContextTypes.DEFAULT_TYPE) -> None:
    """Обробник команди /broadcast для відправки повідомлень всім підписаним"""
    if context.args:
        message = " ".join(context.args)
        await update.message.reply_text(f"Відправляю повідомлення всім підписаним користувачам...")
        await broadcast_message(context.application, message)
        await update.message.reply_text("✅ Повідомлення відправлено всім підписаним користувачам!")
    else:
        await update.message.reply_text("Використання: /broadcast <текст повідомлення>")


async def post_init(application: Application) -> None:
    """Встановлює опис бота та команди після ініціалізації"""
    bot = application.bot
    # Встановлюємо опис бота, який відображається в "Що вміє цей бот"
    await bot.set_my_description(BOT_DESCRIPTION)
    # Встановлюємо тільки команду /start
    await bot.set_my_commands([
        BotCommand("start", "Запустити бота")
    ])


def main() -> None:
    """Запуск бота"""
    # Створюємо додаток
    application = Application.builder().token(BOT_TOKEN).post_init(post_init).build()

    # Initialize in-memory cache from disk at startup
    try:
        load_subscriptions()
        logger.info("Subscriptions cache initialized")
    except Exception as e:
        logger.error(f"Failed to initialize subscriptions cache: {e}")

    # Додаємо обробники команд
    application.add_handler(CommandHandler("start", start))
    application.add_handler(CommandHandler("broadcast", broadcast_command))
    application.add_handler(MessageHandler(filters.Regex("^Subscribe$"), subscribe_handler))

    # Запускаємо бота
    logger.info("Bot is starting...")
    application.run_polling(allowed_updates=Update.ALL_TYPES)


if __name__ == '__main__':
    main()

