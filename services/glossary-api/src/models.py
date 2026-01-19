from sqlalchemy import Column, Integer, String, Text, ForeignKey, DateTime
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from .database import Base


class Category(Base):
    __tablename__ = "categories"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(100), unique=True, nullable=False)
    name_ru = Column(String(100), nullable=False)
    description = Column(Text)
    created_at = Column(DateTime, server_default=func.now())

    terms = relationship("Term", back_populates="category")


class Term(Base):
    __tablename__ = "terms"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(200), nullable=False)
    name_ru = Column(String(200))
    abbreviation = Column(String(50))
    definition = Column(Text, nullable=False)
    definition_ru = Column(Text)
    category_id = Column(Integer, ForeignKey("categories.id"))
    created_at = Column(DateTime, server_default=func.now())

    category = relationship("Category", back_populates="terms")
    source_relationships = relationship(
        "Relationship",
        foreign_keys="Relationship.source_term_id",
        back_populates="source_term"
    )
    target_relationships = relationship(
        "Relationship",
        foreign_keys="Relationship.target_term_id",
        back_populates="target_term"
    )


class Relationship(Base):
    __tablename__ = "relationships"

    id = Column(Integer, primary_key=True, index=True)
    source_term_id = Column(Integer, ForeignKey("terms.id", ondelete="CASCADE"))
    target_term_id = Column(Integer, ForeignKey("terms.id", ondelete="CASCADE"))
    relationship_type = Column(String(100), nullable=False)
    description = Column(Text)
    created_at = Column(DateTime, server_default=func.now())

    source_term = relationship("Term", foreign_keys=[source_term_id], back_populates="source_relationships")
    target_term = relationship("Term", foreign_keys=[target_term_id], back_populates="target_relationships")
