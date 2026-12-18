
from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.core.dependencies import get_current_parent, get_db
from app.core.security import create_access_token, hash_password, verify_password
from app.models.parent import Parent
from app.schemas.parent import (
    ParentCreate,
    ParentLogin,
    ParentResponse,
    TokenResponse,
)

router = APIRouter(
    prefix="/parents",
    tags=["Parents"]
)


@router.post("/register", response_model=ParentResponse, status_code=status.HTTP_201_CREATED)
def register_parent(parent: ParentCreate, db: Session = Depends(get_db)):

    existing_parent = db.query(Parent).filter(
        Parent.email == parent.email
    ).first()

    if existing_parent:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="Email is already registered."
        )

    new_parent = Parent(
        full_name=parent.full_name,
        email=parent.email,
        password=hash_password(parent.password),
        phone=parent.phone
    )

    db.add(new_parent)
    db.commit()
    db.refresh(new_parent)

    return new_parent


@router.post("/login", response_model=TokenResponse)
def login_parent(credentials: ParentLogin, db: Session = Depends(get_db)):
    parent = db.query(Parent).filter(Parent.email == credentials.email).first()
    if parent is None or not verify_password(
        credentials.password,
        parent.password,
    ):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid email or password.",
            headers={"WWW-Authenticate": "Bearer"},
        )

    try:
        access_token = create_access_token(str(parent.id))
    except RuntimeError as error:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail=str(error),
        ) from error

    return {"access_token": access_token, "token_type": "bearer"}


@router.get("/me", response_model=ParentResponse)
def read_current_parent(
    current_parent: Parent = Depends(get_current_parent),
):
    return current_parent
