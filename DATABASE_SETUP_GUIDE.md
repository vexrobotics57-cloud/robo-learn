# Fees Database Setup Guide

## Overview
Your fees structure is now backed by a SQLite database! This makes it easy to update fees without editing HTML files.

## What Was Added

### 1. **Database Model** (in `app.py`)
   - `Fees` table with fields:
     - `registration_fee` (Default: ₹600)
     - `monthly_fee` (Default: ₹600)
     - `currency` (Default: ₹)
     - `description` (Fees description)
     - `qr_code_url` (Path to QR code image)
     - `last_updated` (Auto timestamp)

### 2. **API Endpoints**
   - `GET /api/fees` - Retrieve current fees structure
   - `POST /api/fees` - Update fees (admin only in future)
   - `GET /fees` - View fees page with dynamic data

### 3. **Updated Files**
   - ✅ `requirements.txt` - Added SQLAlchemy packages
   - ✅ `app.py` - Added database setup & API endpoints
   - ✅ `fees.html` - Now fetches data from API

---

## Installation Steps

### Step 1: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 2: Run the Application
```bash
python app.py
```

The database will automatically create on first run with default values.

---

## How to Use

### View Fees Page
Navigate to: `http://localhost:5000/fees`

The page will automatically fetch and display the latest fees from the database.

### Update Fees (Via API)
```bash
curl -X POST http://localhost:5000/api/fees \
  -H "Content-Type: application/json" \
  -d '{
    "registration_fee": 700,
    "monthly_fee": 650,
    "currency": "₹",
    "description": "Updated fees structure",
    "qr_code_url": "path/to/qr-code.jpeg"
  }'
```

### Get Current Fees (Via API)
```bash
curl http://localhost:5000/api/fees
```

Response:
```json
{
  "success": true,
  "data": {
    "id": 1,
    "registration_fee": 600,
    "monthly_fee": 600,
    "currency": "₹",
    "description": "Registration Kit & Monthly Classes",
    "qr_code_url": "qr-code.jpeg",
    "last_updated": "2026-05-25T12:34:56"
  }
}
```

---

## Database Location
The SQLite database file is created at:
```
c:\Users\soumy\OneDrive\Desktop\HTML\School Project\fees.db
```

---

## Future Enhancements
You can extend this by adding:
- Admin panel to update fees without API calls
- Student payment tracking
- Payment history
- Discount codes
- Installment options

---

## Troubleshooting

### Database file not created?
- Make sure Flask-SQLAlchemy is installed: `pip install Flask-SQLAlchemy`
- Check that the application runs without errors

### API returning 500 error?
- Check terminal for error messages
- Ensure all required packages are installed

### Fees not updating on page?
- Clear browser cache (Ctrl+Shift+Delete)
- Check browser console for errors (F12)
- Verify the API endpoint is responding: `http://localhost:5000/api/fees`

---

**✅ Database setup complete! Your fees structure is now dynamic and easily manageable.**
