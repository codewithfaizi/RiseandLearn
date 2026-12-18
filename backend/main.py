
from fastapi import FastAPI
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError
from app.database.init_db import create_tables
from app.routes.parents import router as parents_router

from app.database.connection import engine

app = FastAPI(
    title="Rise and Learn API",
    description="Backend API for Rise and Learn",
    version="1.0.0"
)
app.include_router(parents_router)

@app.on_event("startup")
def startup():
    create_tables()

@app.get("/")
def home():
    return {
        "message": "Welcome to Rise and Learn Backend!",
        "status": "Running successfully"
    }


@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "application": "Rise and Learn"
    }


@app.get("/test-db")
def test_database():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))

        return {
            "status": "success",
            "message": "PostgreSQL connected successfully!"
        }

    except SQLAlchemyError as e:
        print("DATABASE ERROR:", str(e))
        return {
            "status": "error",
            "message": "Database connection failed. Check the VS Code terminal."
        }
