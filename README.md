# Blockchain Metrics Platform

Система для работы с метриками производительности блокчейн-платформ, включающая глоссарий терминов и интерактивную визуализацию связей.

## Архитектура

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│   Frontend      │────▶│   Glossary API  │────▶│   PostgreSQL    │
│   (React)       │     │   (FastAPI)     │     │   Database      │
│   Port: 3000    │     │   Port: 8000    │     │   Port: 5432    │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

## Быстрый старт

### Требования
- Docker 20.10+
- Docker Compose 2.0+

### Запуск

```bash
# Клонировать репозиторий
cd praktika

# Запустить все сервисы
docker-compose up --build

# Или в фоновом режиме
docker-compose up -d --build
```

### Доступ к сервисам

- **Frontend (граф)**: http://localhost:3000
- **API документация (Swagger)**: http://localhost:8000/docs
- **API (ReDoc)**: http://localhost:8000/redoc

## API Endpoints

### Категории
| Метод | URL | Описание |
|-------|-----|----------|
| GET | `/api/v1/categories` | Список всех категорий |
| GET | `/api/v1/categories/{id}` | Категория по ID |

### Термины
| Метод | URL | Описание |
|-------|-----|----------|
| GET | `/api/v1/terms` | Все термины |
| GET | `/api/v1/terms?category=metrics` | Фильтр по категории |
| GET | `/api/v1/terms?search=TPS` | Поиск по названию |
| GET | `/api/v1/terms/{id}` | Термин по ID |

### Специализированные эндпоинты
| Метод | URL | Описание |
|-------|-----|----------|
| GET | `/api/v1/platforms` | Блокчейн-платформы |
| GET | `/api/v1/metrics` | Метрики производительности |
| GET | `/api/v1/algorithms` | Консенсусные алгоритмы |
| GET | `/api/v1/graph` | Данные для визуализации |
| GET | `/api/v1/graph?platform=Ethereum` | Граф для конкретной платформы |

### Примеры запросов

```bash
# Получить все термины
curl http://localhost:8000/api/v1/terms

# Фильтр по категории
curl http://localhost:8000/api/v1/terms?category=metrics

# Поиск
curl http://localhost:8000/api/v1/terms?search=Proof

# Данные для графа
curl http://localhost:8000/api/v1/graph
```

## Структура проекта

```
praktika/
├── docker-compose.yml          # Конфигурация Docker Compose
├── README.md                   # Документация
├── services/
│   ├── glossary-api/           # Backend API
│   │   ├── Dockerfile
│   │   ├── requirements.txt
│   │   └── src/
│   │       ├── main.py         # FastAPI приложение
│   │       ├── models.py       # SQLAlchemy модели
│   │       ├── schemas.py      # Pydantic схемы
│   │       ├── database.py     # Подключение к БД
│   │       └── config.py       # Конфигурация
│   ├── graph-visualization/    # Frontend
│   │   ├── Dockerfile
│   │   ├── nginx.conf
│   │   ├── package.json
│   │   ├── public/
│   │   └── src/
│   │       ├── App.js          # React компонент
│   │       └── index.css       # Стили
│   └── database/
│       └── init/
│           ├── 01_schema.sql   # Схема БД
│           └── 02_data.sql     # Начальные данные
└── docs/                       # Дополнительная документация
```

## Технологии

### Backend
- **Python 3.11** - язык программирования
- **FastAPI** - веб-фреймворк с автодокументацией
- **SQLAlchemy** - ORM для работы с БД
- **Pydantic** - валидация данных
- **Uvicorn** - ASGI сервер

### Frontend
- **React 18** - UI библиотека
- **vis-network** - визуализация графов
- **Axios** - HTTP клиент
- **Nginx** - веб-сервер

### База данных
- **PostgreSQL 15** - реляционная СУБД

### Инфраструктура
- **Docker** - контейнеризация
- **Docker Compose** - оркестрация

## Обоснование выбора Docker

| Критерий | Docker | Podman | Отечественные аналоги |
|----------|--------|--------|----------------------|
| Экосистема | +++ | ++ | + |
| Документация | +++ | ++ | + |
| Docker Compose | Нативно | Совместим | Ограничено |
| Rootless режим | + | +++ | + |
| Поддержка сообщества | +++ | ++ | + |

**Вывод**: Docker выбран как оптимальное решение для данного проекта благодаря:
- Широкой экосистеме и документации
- Нативной поддержке Docker Compose
- Простоте развёртывания и отладки

## Управление контейнерами

```bash
# Остановить сервисы
docker-compose down

# Просмотр логов
docker-compose logs -f

# Логи конкретного сервиса
docker-compose logs -f glossary-api

# Перезапуск сервиса
docker-compose restart glossary-api

# Очистка (включая volumes)
docker-compose down -v
```

## Разработка

### Локальный запуск API (без Docker)

```bash
cd services/glossary-api
pip install -r requirements.txt
uvicorn src.main:app --reload --host 0.0.0.0 --port 8000
```

### Локальный запуск Frontend (без Docker)

```bash
cd services/graph-visualization
npm install
npm start
```

## Лицензия

MIT License
