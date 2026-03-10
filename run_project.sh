#!/bin/bash
echo "=========================================="
echo "  Flipkart Django Project - Setup & Run"
echo "=========================================="
echo ""
echo "[1/4] Installing requirements..."
pip install -r requirements.txt
echo ""
echo "[2/4] Running database migrations..."
python manage.py migrate
echo ""
echo "[3/4] Loading sample products..."
python manage.py loaddata store/fixtures/sample_products.json
echo ""
echo "[4/4] Creating admin account (admin / admin123)..."
python -c "
import django, os
os.environ.setdefault('DJANGO_SETTINGS_MODULE','flipkart.settings')
django.setup()
from django.contrib.auth.models import User
User.objects.filter(username='admin').exists() or User.objects.create_superuser('admin','admin@example.com','admin123')
print('Admin ready.')
"
echo ""
echo "=========================================="
echo " READY! Open: http://127.0.0.1:8000/"
echo " Admin panel: http://127.0.0.1:8000/admin/"
echo " Manage Products: http://127.0.0.1:8000/manage-products/"
echo " Login: admin / admin123"
echo "=========================================="
python manage.py runserver
