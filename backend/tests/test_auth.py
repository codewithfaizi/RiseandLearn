import os
import unittest
from datetime import datetime, timedelta, timezone
from unittest.mock import patch

import jwt
from fastapi import HTTPException
from fastapi.security import HTTPAuthorizationCredentials
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from app.core.dependencies import get_current_parent
from app.core.security import create_access_token
from app.database.connection import Base
from app.routes.parents import login_parent, register_parent
from app.schemas.parent import ParentCreate, ParentLogin


class ParentAuthenticationTests(unittest.TestCase):
    def setUp(self):
        self.secret_key_patcher = patch.dict(
            os.environ,
            {"JWT_SECRET_KEY": "test-key-that-is-at-least-32-characters"},
        )
        self.secret_key_patcher.start()

        self.engine = create_engine("sqlite:///:memory:")
        Base.metadata.create_all(self.engine)
        self.session = sessionmaker(bind=self.engine)()

    def tearDown(self):
        self.session.close()
        self.engine.dispose()
        self.secret_key_patcher.stop()

    def create_parent(self):
        return register_parent(
            ParentCreate(
                full_name="Test Parent",
                email="parent@example.com",
                password="Correct-Horse-123",
            ),
            self.session,
        )

    def test_login_returns_token_for_valid_credentials(self):
        parent = self.create_parent()

        response = login_parent(
            ParentLogin(
                email="parent@example.com",
                password="Correct-Horse-123",
            ),
            self.session,
        )

        authenticated_parent = get_current_parent(
            self.token_credentials(response["access_token"]),
            self.session,
        )
        self.assertEqual(response["token_type"], "bearer")
        self.assertEqual(authenticated_parent.id, parent.id)

    def test_login_rejects_incorrect_password(self):
        self.create_parent()

        with self.assertRaises(HTTPException) as error:
            login_parent(
                ParentLogin(
                    email="parent@example.com",
                    password="Incorrect-Horse-123",
                ),
                self.session,
            )

        self.assertEqual(error.exception.status_code, 401)

    def test_login_reports_missing_jwt_secret_as_service_unavailable(self):
        self.create_parent()

        with patch.dict(os.environ, {}, clear=True):
            with self.assertRaises(HTTPException) as error:
                login_parent(
                    ParentLogin(
                        email="parent@example.com",
                        password="Correct-Horse-123",
                    ),
                    self.session,
                )

        self.assertEqual(error.exception.status_code, 503)

    def test_authentication_rejects_missing_credentials(self):
        with self.assertRaises(HTTPException) as error:
            get_current_parent(None, self.session)

        self.assertEqual(error.exception.status_code, 401)

    def test_authentication_rejects_invalid_token(self):
        with self.assertRaises(HTTPException) as error:
            get_current_parent(
                self.token_credentials("invalid-token"),
                self.session,
            )

        self.assertEqual(error.exception.status_code, 401)

    def test_authentication_rejects_expired_token(self):
        expired_token = jwt.encode(
            {
                "sub": "1",
                "exp": datetime.now(timezone.utc) - timedelta(minutes=1),
            },
            os.environ["JWT_SECRET_KEY"],
            algorithm="HS256",
        )

        with self.assertRaises(HTTPException) as error:
            get_current_parent(
                self.token_credentials(expired_token),
                self.session,
            )

        self.assertEqual(error.exception.status_code, 401)

    def test_token_creation_requires_a_configured_secret(self):
        with patch.dict(os.environ, {}, clear=True):
            with self.assertRaises(RuntimeError):
                create_access_token("1")

    @staticmethod
    def token_credentials(token):
        return HTTPAuthorizationCredentials(
            scheme="Bearer",
            credentials=token,
        )


if __name__ == "__main__":
    unittest.main()
