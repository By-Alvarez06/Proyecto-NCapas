#!/bin/sh
set -e

if [ "${DB_ENGINE}" = "django.db.backends.postgresql" ]; then
    echo "Esperando al nodo de datos PostgreSQL en ${DB_HOST:-datos}:${DB_PORT:-5432}..."
    until pg_isready -h "${DB_HOST:-datos}" -p "${DB_PORT:-5432}" -U "${DB_USER:-eventos_user}" -d "${DB_NAME:-eventos_db}" >/dev/null 2>&1; do
        sleep 1
    done
    echo "Nodo de datos PostgreSQL disponible."
fi

python manage.py migrate --noinput
python manage.py collectstatic --noinput

exec gunicorn eventos_deportivos.wsgi:application \
    --bind 0.0.0.0:8000 \
    --workers 3 \
    --access-logfile - \
    --error-logfile -
