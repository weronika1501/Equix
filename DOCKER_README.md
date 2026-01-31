# Equix Docker - Instrukcja użytkowania

## 🐳 Uruchomienie aplikacji z Docker

### Wymagania
- Docker Desktop zainstalowany i uruchomiony
- Docker Compose

### Architektura kontenerów

Aplikacja składa się z 3 osobnych kontenerów:

1. **db** - PostgreSQL 15 (baza danych)
2. **backend** - Django REST API (port 8000)
3. **frontend** - Node.js/React (port 3000, placeholder)

### Pierwsze uruchomienie

1. **Zbuduj i uruchom kontenery:**
```bash
docker-compose up --build
```

2. **Aplikacja będzie dostępna:**
- Backend API: http://localhost:8000/api/
- Admin Panel: http://localhost:8000/admin/
- Frontend: http://localhost:3000/ (placeholder)

3. **Domyślne dane logowania:**
- Username: `admin`
- Password: `admin123`

### Codzienne użytkowanie

**Uruchomienie:**
```bash
docker-compose up
```

**Uruchomienie w tle:**
```bash
docker-compose up -d
```

**Zatrzymanie:**
```bash
docker-compose down
```

**Restart:**
```bash
docker-compose restart
```

**Zatrzymanie i usunięcie wolumenów (resetuje bazę danych):**
```bash
docker-compose down -v
```

### Zarządzanie

**Zobacz logi:**
```bash
docker-compose logs -f
```

**Logi konkretnego kontenera:**
```bash
docker-compose logs -f backend
docker-compose logs -f db
docker-compose logs -f frontend
```

**Wykonaj komendę w kontenerze backendu:**
```bash
docker-compose exec backend python manage.py <komenda>
```

**Przykłady:**
```bash
# Utwórz migracje
docker-compose exec backend python manage.py makemigrations

# Zastosuj migracje
docker-compose exec backend python manage.py migrate

# Utwórz superusera (ręcznie)
docker-compose exec backend python manage.py createsuperuser

# Otwórz shell Django
docker-compose exec backend python manage.py shell

# Wejdź do kontenera
docker-compose exec backend /bin/bash
```

**PostgreSQL - połączenie:**
```bash
# Wejdź do kontenera bazy danych
docker-compose exec db psql -U equix_user -d equix_db

# Lub z zewnątrz (jeśli masz psql)
psql -h localhost -U equix_user -d equix_db
```

### Struktura wolumenów

- `postgres_data` - dane PostgreSQL (persystentne)
- `static_volume` - pliki statyczne Django
- `media_volume` - przesłane przez użytkowników pliki

### Konfiguracja

**Zmienne środowiskowe** można edytować w:
- `docker-compose.yml` (sekcja environment dla każdego serwisu)
- `.env.docker` (przykładowa konfiguracja)

### Frontend

Aktualnie frontend jest placeholderem. Aby dodać React/Next.js:

1. Utwórz aplikację w katalogu `frontend/`:
```bash
npx create-react-app frontend
# lub
npx create-next-app frontend
```

2. W pliku `frontend/package.json` dodaj proxy:
```json
{
  "proxy": "http://backend:8000"
}
```

3. Restart Docker:
```bash
docker-compose restart frontend
```

### API Endpoints

Po uruchomieniu dostępne są:

- **Accounts:** http://localhost:8000/api/accounts/
  - Register: POST /api/accounts/auth/register/
  - Login: POST /api/accounts/auth/login/
  - Profile: GET /api/accounts/users/me/

- **Horses:** http://localhost:8000/api/horses/
  - GET/POST /api/horses/horses/
  - GET/POST /api/horses/notes/
  - GET/POST /api/horses/feeding/

- **Calendar:** http://localhost:8000/api/calendar/
  - GET/POST /api/calendar/sessions/
  - GET/POST /api/calendar/visits/
  - GET/POST /api/calendar/tasks/

- **News:** http://localhost:8000/api/news/
  - GET/POST /api/news/posts/
  - GET/POST /api/news/comments/

### Troubleshooting

**Problem: Port 5432/8000/3000 zajęty**
```bash
# Zmień porty w docker-compose.yml
ports:
  - "5433:5432"  # zamiast 5432:5432
```

**Problem: Baza danych nie startuje**
```bash
# Sprawdź logi
docker-compose logs db

# Usuń wolumen i utwórz od nowa
docker-compose down -v
docker-compose up --build
```

**Problem: Backend nie widzi zmian w kodzie**
```bash
# Przebuduj kontener
docker-compose up --build backend
```

**Problem: Brak modułu Python**
```bash
# Dodaj do requirements.txt
# Przebuduj
docker-compose up --build backend
```

### Produkcja

Dla środowiska produkcyjnego:

1. Zmień `DEBUG=False` w zmiennych środowiskowych
2. Zmień `SECRET_KEY` na losowy klucz
3. Zaktualizuj `ALLOWED_HOSTS`
4. Odkomentuj sekcję `nginx` w docker-compose.yml
5. Użyj `gunicorn` zamiast `runserver`

## 📚 Dokumentacja

- Django: https://docs.djangoproject.com/
- Docker: https://docs.docker.com/
- PostgreSQL: https://www.postgresql.org/docs/
