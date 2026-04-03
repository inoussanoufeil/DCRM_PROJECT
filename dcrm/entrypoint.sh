#!/bin/sh
set -e
export DB_PASSWORD=$(cat /run/secrets/db_password)
export DJANGO_SECRET_KEY=$(cat /run/secrets/django_key)

echo "⏳ Attente de la base de données..."

until python -c "
import MySQLdb, os, sys
try:
    MySQLdb.connect(
        host='db',
        user='dcrm_user',
        password=os.environ['DB_PASSWORD'],
        database='dcrm_db'
    )
    sys.exit(0)
except Exception as e:
    print(f'   Erreur: {e}')
    sys.exit(1)
"; do
    sleep 2
done

echo "Base de données prête !"
echo "Migrations..."
python manage.py migrate --noinput

echo "Démarrage..."
exec "$@"
