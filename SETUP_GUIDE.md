# Quick Setup Guide - POS MOTO

## ⚡ Quick Start (Windows with XAMPP)

### Step 1: Start XAMPP
1. Open XAMPP Control Panel
2. Start **Apache** and **MySQL** services
3. Click "Admin" button next to MySQL to open phpMyAdmin

### Step 2: Create Database
In phpMyAdmin:
1. Click "New" to create a database
2. Name it: `pos_moto`
3. Click "Create"

### Step 3: Install Backend
Open Command Prompt or PowerShell:
```cmd
cd C:\xampp\htdocs\pos_moto\backend
npm install
npm run dev
```

Wait for message: "✅ Server running on port 5000"

### Step 4: Install Frontend
Open a NEW Command Prompt/PowerShell window:
```cmd
cd C:\xampp\htdocs\pos_moto\frontend
npm install
npm run dev
```

Wait for message about Next.js starting on port 3000

### Step 5: Create Admin User
Open another Command Prompt:
```cmd
curl -X POST http://localhost:5000/api/auth/register -H "Content-Type: application/json" -d "{\"username\":\"admin\",\"email\":\"admin@pos.com\",\"password\":\"admin123\",\"full_name\":\"Admin User\",\"role\":\"admin\"}"
```

Or use Postman/Insomnia to POST to `http://localhost:5000/api/auth/register`:
```json
{
  "username": "admin",
  "email": "admin@pos.com",
  "password": "admin123",
  "full_name": "Admin User",
  "role": "admin"
}
```

### Step 6: Login
1. Open browser: http://localhost:3000
2. Login with:
   - Username: `admin`
   - Password: `admin123`

## 🎯 Quick Test

After logging in:
1. **Add a Category**: Go to Inventory → Categories → Add
2. **Add a Product**: Go to Inventory → Products → Add Product
3. **Make a Sale**: Go to Sales → New Sale
4. **View Dashboard**: Return to home page

## ❗ Common Issues

**"Cannot connect to database"**
- Make sure XAMPP MySQL is running
- Check database name is exactly `pos_moto`

**"Port already in use"**
- Backend: Change PORT in backend/.env
- Frontend: Use `npm run dev -- -p 3001`

**"npm not found"**
- Install Node.js from nodejs.org
- Restart command prompt after installation

**Blank page on frontend**
- Check backend is running (port 5000)
- Check browser console for errors
- Verify .env.local exists in frontend folder

## 📱 Mobile Testing

To test on mobile device:
1. Find your computer's IP address: `ipconfig` (look for IPv4)
2. Update frontend/.env.local: `NEXT_PUBLIC_API_URL=http://YOUR_IP:5000/api`
3. Open on mobile: `http://YOUR_IP:3000`

## 🔐 Default Credentials

After creating admin user:
- **Username**: admin
- **Password**: admin123

**⚠️ Change these in production!**

## 📞 Need Help?

Check the main README.md for:
- Detailed documentation
- API endpoints
- Feature guides
- Troubleshooting

---

**You're all set! Happy selling! 🎉**

