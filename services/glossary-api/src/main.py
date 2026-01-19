from fastapi import FastAPI, Depends, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
from typing import List, Optional

from .config import get_settings
from .database import get_db
from .models import Category, Term, Relationship
from .schemas import (
    CategoryResponse, TermResponse, RelationshipResponse,
    GraphData, GraphNode, GraphEdge
)

settings = get_settings()

app = FastAPI(
    title=settings.api_title,
    version=settings.api_version,
    description=settings.api_description,
    docs_url="/docs",
    redoc_url="/redoc"
)

# CORS для фронтенда
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/", tags=["Health"])
def root():
    return {
        "message": "Blockchain Glossary API",
        "version": settings.api_version,
        "docs": "/docs"
    }


@app.get("/health", tags=["Health"])
def health_check():
    return {"status": "healthy"}


# Categories endpoints
@app.get("/api/v1/categories", response_model=List[CategoryResponse], tags=["Categories"])
def get_categories(db: Session = Depends(get_db)):
    """Получить список всех категорий"""
    return db.query(Category).all()


@app.get("/api/v1/categories/{category_id}", response_model=CategoryResponse, tags=["Categories"])
def get_category(category_id: int, db: Session = Depends(get_db)):
    """Получить категорию по ID"""
    category = db.query(Category).filter(Category.id == category_id).first()
    if not category:
        raise HTTPException(status_code=404, detail="Category not found")
    return category


# Terms endpoints
@app.get("/api/v1/terms", response_model=List[TermResponse], tags=["Terms"])
def get_terms(
    category: Optional[str] = Query(None, description="Фильтр по названию категории"),
    search: Optional[str] = Query(None, description="Поиск по названию или аббревиатуре"),
    db: Session = Depends(get_db)
):
    """Получить список терминов с возможностью фильтрации"""
    query = db.query(Term)

    if category:
        query = query.join(Category).filter(Category.name == category)

    if search:
        search_pattern = f"%{search}%"
        query = query.filter(
            (Term.name.ilike(search_pattern)) |
            (Term.name_ru.ilike(search_pattern)) |
            (Term.abbreviation.ilike(search_pattern))
        )

    return query.all()


@app.get("/api/v1/terms/{term_id}", response_model=TermResponse, tags=["Terms"])
def get_term(term_id: int, db: Session = Depends(get_db)):
    """Получить термин по ID"""
    term = db.query(Term).filter(Term.id == term_id).first()
    if not term:
        raise HTTPException(status_code=404, detail="Term not found")
    return term


# Platforms endpoint (фильтр по категории platforms)
@app.get("/api/v1/platforms", response_model=List[TermResponse], tags=["Platforms"])
def get_platforms(db: Session = Depends(get_db)):
    """Получить список всех блокчейн-платформ"""
    return db.query(Term).join(Category).filter(Category.name == "platforms").all()


# Metrics endpoint (фильтр по категории metrics)
@app.get("/api/v1/metrics", response_model=List[TermResponse], tags=["Metrics"])
def get_metrics(db: Session = Depends(get_db)):
    """Получить список всех метрик производительности"""
    return db.query(Term).join(Category).filter(Category.name == "metrics").all()


# Algorithms endpoint
@app.get("/api/v1/algorithms", response_model=List[TermResponse], tags=["Algorithms"])
def get_algorithms(db: Session = Depends(get_db)):
    """Получить список всех консенсусных алгоритмов"""
    return db.query(Term).join(Category).filter(Category.name == "algorithms").all()


# Graph endpoint
@app.get("/api/v1/graph", response_model=GraphData, tags=["Graph"])
def get_graph_data(
    platform: Optional[str] = Query(None, description="Фильтр по платформе"),
    db: Session = Depends(get_db)
):
    """Получить данные для визуализации графа связей"""
    # Получаем все термины
    terms_query = db.query(Term)
    terms = terms_query.all()

    # Создаём узлы
    nodes = []
    term_ids = set()

    for term in terms:
        category_name = term.category.name if term.category else "unknown"
        nodes.append(GraphNode(
            id=term.id,
            label=term.abbreviation or term.name,
            title=f"{term.name}\n{term.definition_ru or term.definition}",
            group=category_name,
            abbreviation=term.abbreviation
        ))
        term_ids.add(term.id)

    # Получаем связи
    relationships_query = db.query(Relationship)

    if platform:
        # Фильтруем связи по платформе
        platform_term = db.query(Term).filter(Term.name.ilike(f"%{platform}%")).first()
        if platform_term:
            relationships_query = relationships_query.filter(
                (Relationship.source_term_id == platform_term.id) |
                (Relationship.target_term_id == platform_term.id)
            )

    relationships = relationships_query.all()

    # Создаём рёбра
    edges = []
    for rel in relationships:
        if rel.source_term_id in term_ids and rel.target_term_id in term_ids:
            edges.append(GraphEdge(
                from_node=rel.source_term_id,
                to_node=rel.target_term_id,
                label=rel.relationship_type.replace("_", " "),
                title=rel.description
            ))

    return GraphData(nodes=nodes, edges=edges)


@app.get("/api/v1/relationships", response_model=List[RelationshipResponse], tags=["Relationships"])
def get_relationships(db: Session = Depends(get_db)):
    """Получить список всех связей между терминами"""
    return db.query(Relationship).all()
