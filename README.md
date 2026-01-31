# Equix - Aplikacja do Zarządzania Ośrodkiem Jeździeckim

Responsywna aplikacja mobilna do zarządzania ośrodkiem jeździeckim z architekturą Offline First.

## Tech Stack

- **Backend**: Python 3.11+, Django 4.2+
- **API**: Django REST Framework
- **Database**: PostgreSQL
- **Architecture**: Monolithic with Offline First approach

## Funkcjonalności

### Moduł Koni
- Zarządzanie danymi koni (imię, data urodzenia, płeć, rasa, maść, właściciel)
- Edytowalne uwagi o koniach
- System planowania karmienia

## Instalacja

### Wymagania
- Python 3.11 lub nowszy
- PostgreSQL 13 lub nowszy
- pip

### Kroki instalacji

1. Sklonuj repozytorium:
```bash
git clone <repository-url>
cd Equix
```

2. Utwórz wirtualne środowisko:
```bash
python -m venv venv
```

3. Aktywuj wirtualne środowisko:
```bash
# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

4. Zainstaluj zależności:
```bash
pip install -r requirements.txt
```

5. Utwórz plik `.env` na podstawie `.env.example`:
```bash
copy .env.example .env
```

6. Edytuj plik `.env` i ustaw poprawne dane:
```
SECRET_KEY=your-secret-key
DB_NAME=equix_db
DB_USER=your-db-user
DB_PASSWORD=your-db-password
```

7. Utwórz bazę danych PostgreSQL:
```sql
CREATE DATABASE equix_db;
```

8. Wykonaj migracje:
```bash
python manage.py makemigrations
python manage.py migrate
```

9. Utwórz superusera:
```bash
python manage.py createsuperuser
```

10. Uruchom serwer deweloperski:
```bash
python manage.py runserver
```

Aplikacja będzie dostępna pod adresem: http://127.0.0.1:8000/

Panel administracyjny: http://127.0.0.1:8000/admin/

## Struktura Projektu

```
Equix/
├── equix/              # Główny projekt Django
│   ├── settings.py     # Konfiguracja projektu
│   ├── urls.py         # Główne URLe
│   └── wsgi.py         # WSGI config
├── horses/             # Aplikacja moduł koni
│   ├── models.py       # Modele danych
│   ├── views.py        # Widoki API
│   ├── admin.py        # Konfiguracja panelu admin
│   └── urls.py         # URLe aplikacji
├── manage.py           # Django CLI
├── requirements.txt    # Zależności Python
└── README.md          # Dokumentacja
```

## Modele Danych

### CustomUser
- Rozszerzony model użytkownika
- Role: Administrator Stajni, Właściciel Konia

### Horse
- Dane podstawowe konia
- Powiązanie z właścicielem

### HorseNotes
- Uwagi i informacje o koniu
- Edytowalne przez właściciela

### FeedingSchedule
- Plan karmienia konia
- Edytowalny przez właściciela

## Standardy Kodu

- PEP 8 compliance
- Angielskie nazwy zmiennych i funkcji
- Pełna dokumentacja w docstrings
- Type hints gdzie możliwe

## Licencja

Proprietary - All rights reserved

## Kontakt

Weronika - właściciel projektu
