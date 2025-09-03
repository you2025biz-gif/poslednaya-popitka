@echo off
echo 🚀 Деплой Telegram Mini App на Heroku...

REM Проверяем наличие Heroku CLI
heroku --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Heroku CLI не установлен. Установите его с https://devcenter.heroku.com/articles/heroku-cli
    pause
    exit /b 1
)

REM Проверяем авторизацию в Heroku
heroku auth:whoami >nul 2>&1
if %errorlevel% neq 0 (
    echo 🔐 Авторизуйтесь в Heroku:
    heroku login
)

REM Создаем приложение
set APP_NAME=garant-bot-mini-app-%RANDOM%
echo 📱 Создаем приложение: %APP_NAME%

heroku create %APP_NAME%
if %errorlevel% neq 0 (
    echo ⚠️ Приложение уже существует или произошла ошибка
    set /p APP_NAME="Введите имя существующего приложения: "
)

REM Настраиваем переменные окружения
echo ⚙️ Настраиваем переменные окружения...
heroku config:set API_TOKEN="8273905158:AAHgvQ6mniKm6i_Ceb_mNzPnxVvgd-K9RDs" --app %APP_NAME%
heroku config:set ADMIN_ID="7690554747" --app %APP_NAME%

REM Инициализируем git репозиторий
echo 📦 Инициализируем git репозиторий...
git init
git add .
git commit -m "Initial commit: Telegram Mini App"

REM Добавляем Heroku remote
echo 🔗 Добавляем Heroku remote...
heroku git:remote -a %APP_NAME%

REM Деплоим
echo 🚀 Деплоим приложение...
git push heroku main

REM Проверяем статус
echo 📊 Проверяем статус приложения...
heroku ps --app %APP_NAME%

echo.
echo 🎉 Деплой завершен!
echo 📱 URL приложения: https://%APP_NAME%.herokuapp.com
echo 🌐 URL Mini App: https://%APP_NAME%.herokuapp.com/mini_app/
echo.
echo 📝 Не забудьте:
echo 1. Обновить URL в боте (main_handlers.py)
echo 2. Настроить веб-хук в Telegram
echo 3. Протестировать работу Mini App
echo.
echo 🔧 Полезные команды:
echo heroku logs --tail --app %APP_NAME%  # Просмотр логов
echo heroku ps:scale web=1 --app %APP_NAME%  # Запуск приложения
echo heroku open --app %APP_NAME%  # Открыть приложение в браузере

pause
