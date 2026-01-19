from pydantic import BaseModel
from typing import Optional, List
from datetime import datetime


class CategoryBase(BaseModel):
    name: str
    name_ru: str
    description: Optional[str] = None


class CategoryResponse(CategoryBase):
    id: int
    created_at: Optional[datetime] = None

    class Config:
        from_attributes = True


class TermBase(BaseModel):
    name: str
    name_ru: Optional[str] = None
    abbreviation: Optional[str] = None
    definition: str
    definition_ru: Optional[str] = None


class TermResponse(TermBase):
    id: int
    category_id: Optional[int] = None
    category: Optional[CategoryResponse] = None
    created_at: Optional[datetime] = None

    class Config:
        from_attributes = True


class RelationshipBase(BaseModel):
    source_term_id: int
    target_term_id: int
    relationship_type: str
    description: Optional[str] = None


class RelationshipResponse(RelationshipBase):
    id: int
    created_at: Optional[datetime] = None

    class Config:
        from_attributes = True


# Схемы для графа
class GraphNode(BaseModel):
    id: int
    label: str
    title: str
    group: str
    abbreviation: Optional[str] = None


class GraphEdge(BaseModel):
    from_node: int
    to_node: int
    label: str
    title: Optional[str] = None

    class Config:
        populate_by_name = True


class GraphData(BaseModel):
    nodes: List[GraphNode]
    edges: List[GraphEdge]
