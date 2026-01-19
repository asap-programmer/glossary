-- Схема базы данных для глоссария блокчейн-терминов

-- Таблица категорий
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    name_ru VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица терминов глоссария
CREATE TABLE terms (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    name_ru VARCHAR(200),
    abbreviation VARCHAR(50),
    definition TEXT NOT NULL,
    definition_ru TEXT,
    category_id INTEGER REFERENCES categories(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица связей для графа (платформа-метрика, платформа-алгоритм и т.д.)
CREATE TABLE relationships (
    id SERIAL PRIMARY KEY,
    source_term_id INTEGER REFERENCES terms(id) ON DELETE CASCADE,
    target_term_id INTEGER REFERENCES terms(id) ON DELETE CASCADE,
    relationship_type VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(source_term_id, target_term_id, relationship_type)
);

-- Индексы для ускорения запросов
CREATE INDEX idx_terms_category ON terms(category_id);
CREATE INDEX idx_relationships_source ON relationships(source_term_id);
CREATE INDEX idx_relationships_target ON relationships(target_term_id);
