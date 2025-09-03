# 🚀 Настройка Telegram Mini App

## 📋 Пошаговая инструкция

### 1. Деплой Mini App

#### Вариант A: Heroku (рекомендуется)

1. **Установите Heroku CLI**:
   - Windows: [Скачать](https://devcenter.heroku.com/articles/heroku-cli)
   - Linux/Mac: `curl https://cli-assets.heroku.com/install.sh | sh`

2. **Запустите деплой**:
   ```bash
   # Windows
   deploy.bat
   
   # Linux/Mac
   ./deploy.sh
   ```

3. **Получите URL приложения** (например: `https://your-app-name.herokuapp.com`)

#### Вариант B: Railway

1. Зарегистрируйтесь на [railway.app](https://railway.app)
2. Подключите GitHub репозиторий
3. Автоматический деплой

#### Вариант C: VPS сервер

1. Загрузите файлы на сервер
2. Установите зависимости: `pip install -r requirements.txt`
3. Запустите API: `python api.py`

### 2. Настройка URL в боте

Откройте файл `main_handlers.py` и замените URL:

```python
# Найдите эту строку:
web_app=types.WebAppInfo(url="https://your-domain.com/mini_app/")

# Замените на ваш URL:
web_app=types.WebAppInfo(url="https://your-app-name.herokuapp.com/mini_app/")
```

### 3. Настройка конфигурации Mini App

Откройте файл `mini_app/config.js` и обновите:

```javascript
const CONFIG = {
    // Замените на ваш API URL
    API_BASE_URL: 'https://your-app-name.herokuapp.com',
    
    // Замените на ваш Mini App URL
    MINI_APP_URL: 'https://your-app-name.herokuapp.com/mini_app/',
    
    // Остальные настройки оставьте как есть
    BOT_TOKEN: '8273905158:AAHgvQ6mniKm6i_Ceb_mNzPnxVvgd-K9RDs',
    ADMIN_ID: 7690554747,
    TON_WALLET_ADDRESS: 'UQCow0sO7p9izwbvm8XMYlEfEirNEW-yXPqyS_rcTmS-GUtg',
    // ...
};
```

### 4. Настройка веб-хука в Telegram

1. **Откройте бота в Telegram** и отправьте команду `/start`
2. **Нажмите кнопку "🌐 Открыть веб-интерфейс"**
3. **Mini App должен открыться** в Telegram

### 5. Тестирование

#### Проверьте основные функции:

1. **Открытие Mini App**:
   - Команда `/start` → кнопка "🌐 Открыть веб-интерфейс"
   - Команда `/webapp` → прямое открытие

2. **Управление балансом**:
   - Просмотр баланса
   - Создание заявки на пополнение
   - Создание заявки на вывод

3. **Создание сделок**:
   - Создание сделки на продажу
   - Создание сделки на покупку
   - Просмотр активных сделок

4. **История операций**:
   - Просмотр истории
   - Фильтрация по типам

### 6. Возможные проблемы и решения

#### ❌ Mini App не открывается

**Проблема**: Кнопка не работает или показывает ошибку

**Решение**:
1. Проверьте URL в `main_handlers.py`
2. Убедитесь, что сервер запущен
3. Проверьте логи: `heroku logs --tail --app your-app-name`

#### ❌ API не отвечает

**Проблема**: Ошибки в консоли браузера

**Решение**:
1. Проверьте URL в `config.js`
2. Убедитесь, что API сервер запущен
3. Проверьте CORS настройки

#### ❌ Данные не загружаются

**Проблема**: Пустые экраны или ошибки загрузки

**Решение**:
1. Проверьте подключение к базе данных
2. Убедитесь, что файл `bot_data.json` доступен
3. Проверьте права доступа к файлам

### 7. Дополнительные настройки

#### Настройка домена (опционально)

Если у вас есть собственный домен:

1. **Добавьте домен в Heroku**:
   ```bash
   heroku domains:add your-domain.com --app your-app-name
   ```

2. **Настройте DNS**:
   - CNAME: `www` → `your-app-name.herokuapp.com`
   - CNAME: `@` → `your-app-name.herokuapp.com`

3. **Обновите URL в боте и конфигурации**

#### Настройка SSL (автоматически в Heroku)

Heroku автоматически предоставляет SSL сертификаты для всех приложений.

### 8. Мониторинг и поддержка

#### Просмотр логов

```bash
# Heroku
heroku logs --tail --app your-app-name

# Railway
railway logs

# VPS
tail -f /var/log/your-app.log
```

#### Проверка статуса

```bash
# Heroku
heroku ps --app your-app-name

# Railway
railway status
```

### 9. Обновление Mini App

При внесении изменений:

1. **Обновите файлы**
2. **Задеплойте изменения**:
   ```bash
   git add .
   git commit -m "Update Mini App"
   git push heroku main
   ```
3. **Проверьте работу**

### 10. Безопасность

#### Рекомендации:

1. **Используйте HTTPS** (автоматически в Heroku)
2. **Настройте CORS** правильно
3. **Валидируйте все данные** на сервере
4. **Используйте переменные окружения** для секретов
5. **Регулярно обновляйте зависимости**

## 🎉 Готово!

Ваш Telegram Mini App готов к использованию! 

**Основные URL:**
- Mini App: `https://your-app-name.herokuapp.com/mini_app/`
- API: `https://your-app-name.herokuapp.com/api/`

**Команды бота:**
- `/start` - главное меню с кнопкой Mini App
- `/webapp` - прямое открытие Mini App

При возникновении проблем проверьте логи и убедитесь в правильности всех URL в конфигурации.
