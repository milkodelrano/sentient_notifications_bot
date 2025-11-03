#!/usr/bin/env python3
"""Скрипт для відправки push повідомлень всім підписаним користувачам"""
import asyncio
import sys
import logging
from telegram import Bot
from bot import BOT_TOKEN, load_subscriptions

logging.basicConfig(
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    level=logging.INFO
)
logger = logging.getLogger(__name__)


async def send_push_message(message: str):
    """Відправляє повідомлення всім підписаним користувачам"""
    bot = Bot(token=BOT_TOKEN)
    subscriptions = load_subscriptions()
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
    await bot.close()


if __name__ == '__main__':
    # Use CLI argument as message, default to "test1"
    msg = "test1" if len(sys.argv) == 1 else " ".join(sys.argv[1:])
    asyncio.run(send_push_message(msg))

