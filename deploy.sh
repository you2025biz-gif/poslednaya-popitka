#!/bin/bash

# Скрипт для деплоя Mini App на Heroku

echo "🚀 Деплой Telegram Mini App на Heroku..."

# Проверяем наличие Heroku CLI
if ! command -v heroku &> /dev/null; then
    echo "❌ Heroku CLI не установлен. Установите его с https://devcenter.heroku.com/articles/heroku-cli"
    exit 1
fi

# Проверяем авторизацию в Heroku
if ! heroku auth:whoami &> /dev/null; then
    echo "🔐 Авторизуйтесь в Heroku:"
    heroku login
fi

# Создаем приложение (если не существует)
APP_NAME="garant-bot-mini-app-$(date +%s)"
echo "📱 Создаем приложение: $APP_NAME"

if heroku create $APP_NAME; then
    echo "✅ Приложение создано: https://$APP_NAME.herokuapp.com"
else
    echo "⚠️ Приложение уже существует или произошла ошибка"
    read -p "Введите имя существующего приложения: " APP_NAME
fi

# Настраиваем переменные окружения
echo "⚙️ Настраиваем переменные окружения..."
heroku config:set API_TOKEN="8273905158:AAHgvQ6mniKm6i_Ceb_mNzPnxVvgd-K9RDs" --app $APP_NAME
heroku config:set ADMIN_ID="7690554747" --app $APP_NAME

# Инициализируем git репозиторий
echo "📦 Инициализируем git репозиторий..."
git init
git add .
git commit -m "Initial commit: Telegram Mini App"

# Добавляем Heroku remote
echo "🔗 Добавляем Heroku remote..."
heroku git:remote -a $APP_NAME

# Деплоим
echo "🚀 Деплоим приложение..."
git push heroku main

# Проверяем статус
echo "📊 Проверяем статус приложения..."
heroku ps --app $APP_NAME

echo ""
echo "🎉 Деплой завершен!"
echo "📱 URL приложения: https://$APP_NAME.herokuapp.com"
echo "🌐 URL Mini App: https://$APP_NAME.herokuapp.com/mini_app/"
echo ""
echo "📝 Не забудьте:"
echo "1. Обновить URL в боте (main_handlers.py)"
echo "2. Настроить веб-хук в Telegram"
echo "3. Протестировать работу Mini App"
echo ""
echo "🔧 Полезные команды:"
echo "heroku logs --tail --app $APP_NAME  # Просмотр логов"
echo "heroku ps:scale web=1 --app $APP_NAME  # Запуск приложения"
echo "heroku open --app $APP_NAME  # Открыть приложение в браузере"
