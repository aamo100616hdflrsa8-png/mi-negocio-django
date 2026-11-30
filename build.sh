#!/usr/bin/env bash

set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate
# Crea o actualiza el superusuario automáticamente en el despliegue
python manage.py shell -c "from django.contrib.auth import get_user_model; User = get_user_model(); User.objects.filter(username='oscar').exists() or User.objects.create_superuser('oscar', 'aamo100616hdflrsa8@soycecytem.mx', 'oscar123')"