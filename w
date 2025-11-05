import telebot
from telebot import types

TOKEN = ''
bot = telebot.TeleBot(TOKEN)

clovar = {
    "Кулинария": {
        "Как варить макароны?": "Вскипятите воду, добавьте соль, бросьте макароны и варите 8–12 минут.",
        "Чем особо богаты яйца?": "Яйца особо богаты белком, жирами, витаминами, минералами и антидоксидантами.",
        "Что такое 'аль денте'?": "Это итальянский термин, означающий 'на зубок' — идеальная степень готовности пасты или риса: мягкая снаружи, но слегка упругая внутри."
    },
    "Спорт": {
        "Сколько раз в неделю тренироваться для поддержания формы?": "Для поддержания формы — 3–4 раза в неделю. Для набора массы или выносливости — 4–6 раз.",
        "Что пить во время тренировки?": "Простую воду. При интенсивных нагрузках дольше часа — изотоники или вода с электролитами.",
        "Как подобрать вид спорта?": "Стоит прислушаться к внутренним ощущениям: подумать, какие виды спорта всегда казались привлекательными для вас."
    },
    "Искусство": {
        "Что такое искусство модерна (модернизм)?": "Традиционно он обозначает период примерно с 1860 по середину 1960-х годов, в течение которого художники отказывались от традиций, унаследованных от эпохи Возрождения, в пользу новых форм художественного самовыражения.",
        "Что такое импрессионизм?": "Художественное направление конца XIX века, стремящееся передать впечатление от момента, игра света и цвета.",
        "Где находится Мона Лиза?": "В Лувре, Париж, Франция."
    }
}

@bot.message_handler(commands=['start'])
def start(message):
    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    knopka1 = types.KeyboardButton("Кулинария")
    knopka2 = types.KeyboardButton("Спорт")
    knopka3 = types.KeyboardButton("Искусство")
    markup.add(knopka1, knopka2, knopka3)
    bot.send_message(message.chat.id, "Привет! Выбери тему, по которой хочешь узнать больше:", reply_markup=markup)

@bot.message_handler(func=lambda message: message.text in clovar.keys())
def choose_topic(message):
    tema = message.text
    markup = types.ReplyKeyboardMarkup(resize_keyboard=True)
    back = types.KeyboardButton("Назад")
    markup.add(back)
    questions = list(clovar[tema].keys())
    for q in questions:
        markup.add(types.KeyboardButton(q))
    bot.send_message(message.chat.id, f"Выбери вопрос:", reply_markup=markup)

@bot.message_handler(func=lambda message: message.text == "Назад")
def go_back(message):
    start(message)

@bot.message_handler(func=lambda message: any(message.text in q_list for q_list in clovar.values()))
def answer_question(message):
    for tema, questions in clovar.items():
        if message.text in questions:
            bot.send_message(message.chat.id, questions[message.text])
            return

bot.polling(none_stop=True)
