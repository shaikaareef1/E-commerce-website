# ✅ Flipkart Clone — Enhanced Edition
## Ready to run. No setup needed.

### 🚀 Quick Start
```bash
pip install django
python manage.py migrate
python manage.py createsuperuser   # optional
python manage.py runserver
```
Open http://127.0.0.1:8000

### ✨ Features Included
**💳 Payment System** (at checkout)
- Cash on Delivery, UPI, Credit/Debit Card
- Net Banking (8 banks), No-Cost EMI (3–24 months), Pay Later, Wallet

**⭐ Product Reviews**
- 1–5 star rating, review title & body
- Verified Purchase badge (auto from order history)
- Helpful votes, delete own review

**📦 Order Confirmation Page**
- Transaction ID, payment summary, delivery address, order timeline

### 📁 New Apps
- `reviews/` — Review model, views, URLs
- `payments/` — Payment + OrderPayment models, views, URLs

### 🔑 Admin
Visit /admin/ — all models registered (Products, Orders, Reviews, Payments)
