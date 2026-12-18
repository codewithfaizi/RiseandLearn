
from app.database.connection import Base, engine

# Import all models so SQLAlchemy can identify their tables
from app.models import Parent, Learner, Activity, Progress


def create_tables():
    Base.metadata.create_all(bind=engine)
    print("Database tables created successfully!")
