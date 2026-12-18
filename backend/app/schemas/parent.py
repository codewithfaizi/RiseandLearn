
from pydantic import BaseModel, Field, ConfigDict
from typing import Optional


class ParentCreate(BaseModel):
    full_name: str = Field(min_length=2, max_length=100)
    email: str = Field(max_length=150)
    password: str = Field(min_length=8, max_length=128)
    phone: Optional[str] = Field(default=None, max_length=20)


class ParentLogin(BaseModel):
    email: str = Field(min_length=3, max_length=150)
    password: str = Field(min_length=1, max_length=128)


class ParentResponse(BaseModel):
    id: int
    full_name: str
    email: str
    phone: Optional[str] = None

    model_config = ConfigDict(from_attributes=True)


class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
