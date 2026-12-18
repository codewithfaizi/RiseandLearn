# rise_and_learn

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Backend authentication

The FastAPI backend reads configuration from `backend/.env`. Add a
`JWT_SECRET_KEY` value of at least 32 characters before using the login or
authenticated endpoints. Generate one with:

```powershell
python -c "import secrets; print(secrets.token_urlsafe(32))"
```

Run the backend from the `backend` directory with `uvicorn main:app --reload`.
Swagger UI is available at `http://127.0.0.1:8000/docs`; authenticate with the
token returned by `POST /parents/login` to access `GET /parents/me`.
