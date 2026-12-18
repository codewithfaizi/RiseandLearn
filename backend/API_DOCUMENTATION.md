# Backend Authentication

## Authentication Endpoints

| Method | Endpoint | Purpose |
|--------|----------|---------|
| POST | /parents/register | Register a parent |
| POST | /parents/login | Authenticate a parent |
| GET | /parents/me | Retrieve authenticated parent |
| GET | /health | Check backend availability |

## Security

- Password hashing
- JWT token authentication
- Protected API endpoints
- Environment-based secret configuration

## Setup

pip install -r requirements.txt

uvicorn main:app --reload

## Testing

pytest tests/test_auth.py

## Environment Variables

Configure a local .env file using .env.example.
Never commit database passwords or JWT secrets.
