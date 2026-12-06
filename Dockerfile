# Указываем базовый образ
FROM python:3.14

# Устанавливаем рабочую директорию в контейнере
WORKDIR /app

# Копируем файлы с зависимостями
COPY pyproject.toml poetry.lock ./

# Устанавливаем Poetry и зависимости проекта
RUN pip install poetry==2.3.2 \
    && poetry config virtualenvs.create false \
    && poetry install --only main,dev --no-root

# Копируем остальные файлы проекта в контейнер
COPY . .

# Открываем порт 8000
EXPOSE 8000

# Определяем команду запуска приложения
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
