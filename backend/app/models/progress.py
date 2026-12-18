
from sqlalchemy import Column, Integer, ForeignKey, Float, DateTime, Text, String
from sqlalchemy.sql import func
from sqlalchemy.orm import relationship

from app.database.connection import Base


class Progress(Base):
    __tablename__ = "progress"

    id = Column(Integer, primary_key=True, index=True)

    learner_id = Column(
        Integer,
        ForeignKey("learners.id"),
        nullable=False
    )

    activity_id = Column(
        Integer,
        ForeignKey("activities.id"),
        nullable=False
    )

    score = Column(Float, nullable=True)
    completion_status = Column(String(50), default="in_progress")
    feedback = Column(Text, nullable=True)

    completed_at = Column(DateTime(timezone=True), nullable=True)

    created_at = Column(
        DateTime(timezone=True),
        server_default=func.now()
    )

    learner = relationship("Learner")
    activity = relationship("Activity")
