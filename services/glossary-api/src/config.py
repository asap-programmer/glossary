from pydantic_settings import BaseSettings
from functools import lru_cache


class Settings(BaseSettings):
    database_url: str = "postgresql://postgres:postgres@database:5432/glossary"
    api_title: str = "Blockchain Glossary API"
    api_version: str = "1.0.0"
    api_description: str = "API для глоссария терминов блокчейн-технологий и метрик производительности"

    class Config:
        env_file = ".env"


@lru_cache()
def get_settings():
    return Settings()
