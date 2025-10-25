# USER CREDENTIALS - POS MOTO System

## 🔐 All User Accounts (Working & Verified)

### Login URL
**http://localhost:3000**

---

## 👥 User Accounts by Role

### 1. 🔴 ADMIN - Full System Access
```
Username: superadmin
Password: password123
```

**Access & Permissions:**
✅ Dashboard - Full access
✅ Products - Create, Edit, Delete
✅ Categories - Create, Edit, Delete  
✅ Suppliers - Create, Edit, Delete
✅ Purchases - Create, View, Delete
✅ Sales - Create, View, Delete
✅ Reports - All reports including Profit
✅ Users - Create, Edit, Delete users
✅ Profile - Change password

**What Admin Can Do:**
- Manage all users and their roles
- Delete any transaction
- View profit reports
- Full control over inventory
- Access all system features

---

### 2. 🟡 MANAGER - Management Access
```
Username: manager
Password: manager123
```

**Access & Permissions:**
✅ Dashboard - Full access
✅ Products - Create, Edit (No Delete)
✅ Categories - Create, Edit (No Delete)
✅ Suppliers - Create, Edit (No Delete)
✅ Purchases - Create, View (No Delete)
✅ Sales - Create, View (No Delete)
✅ Reports - All reports including Profit
❌ Users - Cannot manage users
✅ Profile - Change password

**What Manager Can Do:**
- Manage inventory and products
- Create purchase orders
- Process sales
- View all reports and analytics
- Manage suppliers
- Cannot delete transactions
- Cannot manage user accounts

---

### 3. 🟢 CASHIER - Sales & Basic Access
```
Username: cashier
Password: cashier123
```

**Access & Permissions:**
✅ Dashboard - View only
✅ Products - View, Search (No Edit)
✅ Categories - View only
✅ Suppliers - View only
❌ Purchases - No access
✅ Sales - Create, View (No Delete)
✅ Reports - Basic reports (No Profit)
❌ Users - No access
✅ Profile - Change password

**What Cashier Can Do:**
- Process sales transactions
- View product information
- Search products by QR/Barcode
- View basic sales reports
- View dashboard metrics
- Cannot edit products or prices
- Cannot access purchases
- Cannot view profit reports
- Cannot manage users

---

## 📋 Quick Reference Table

| Feature | Admin | Manager | Cashier |
|---------|-------|---------|---------|
| Dashboard | ✅ Full | ✅ Full | ✅ View |
| Products | ✅ All | ✅ Edit | 👁️ View |
| Categories | ✅ All | ✅ Edit | 👁️ View |
| Suppliers | ✅ All | ✅ Edit | 👁️ View |
| Purchases | ✅ All | ✅ Create/View | ❌ No |
| Sales | ✅ All | ✅ Create/View | ✅ Create/View |
| Reports | ✅ All | ✅ All | ✅ Basic |
| Profit Report | ✅ Yes | ✅ Yes | ❌ No |
| Users | ✅ All | ❌ No | ❌ No |
| Delete Records | ✅ Yes | ❌ No | ❌ No |

---

## 🧪 Testing Each Role

### Test as Admin
1. Login with: **superadmin** / **password123**
2. You'll see ALL menu items including Users
3. Try creating a new user
4. Try deleting a sale transaction
5. View profit reports

### Test as Manager  
1. Logout (click your name → Logout)
2. Login with: **manager** / **manager123**
3. You'll see Purchases but NOT Users menu
4. Try creating a purchase order
5. View profit reports (allowed)
6. Note: Cannot delete transactions

### Test as Cashier
1. Logout
2. Login with: **cashier** / **cashier123**
3. You'll see ONLY: Dashboard, Products, Sales, Reports
4. NO Purchases or Users menu
5. Try making a sale
6. View basic reports (no profit)
7. Note: Cannot edit products

---

## 🎯 Role-Based Features Summary

### Navigation Visibility

**Admin & Manager See:**
- Dashboard, Inventory (dropdown), Purchases, Sales, Reports, Users (admin only)

**Cashier Sees:**
- Dashboard, Inventory (dropdown), Sales, Reports

### Button Visibility

**In Products Page:**
- Admin/Manager: Edit, Delete, Add buttons visible
- Cashier: Only view and search

**In Sales Page:**
- Admin: Can delete sales
- Manager/Cashier: Cannot delete sales

**In Users Page:**
- Only Admin can access

---

## 💡 Usage Tips

### For Shop Owners (Admin)
- Use **superadmin** account for system management
- Create manager accounts for store managers
- Create cashier accounts for sales staff
- Monitor all activities through reports

### For Store Managers (Manager)
- Use **manager** account for daily operations
- Manage inventory and products
- Create purchase orders
- Cannot delete records for audit trail

### For Sales Staff (Cashier)
- Use **cashier** account for POS operations
- Focus on processing sales
- Cannot modify prices or products
- Limited access maintains data integrity

---

## 🔒 Security Features

✅ JWT token authentication
✅ Role-based access control
✅ Password hashing (bcrypt)
✅ Protected API endpoints
✅ Auto-logout on token expiration
✅ Session management

---

## 📝 Notes

- All passwords are encrypted in the database
- Users cannot access features above their role level
- Attempting to access restricted pages redirects to dashboard
- Token expires after 7 days (auto-logout)
- Each user can change their own password in Profile

---

## 🆘 Troubleshooting

**Can't login?**
- Verify you're using the correct username (case-sensitive)
- Try these exact credentials above
- Check if backend is running (http://localhost:5000)

**Don't see expected menu items?**
- Check your role - menu items depend on user role
- Logout and login again to refresh session

**Getting "Not authorized" errors?**
- You're trying to access a feature not allowed for your role
- Use an account with appropriate permissions

---

## ✅ All Systems Ready!

All three user roles are configured and tested. Each user will see only the features they're supposed to access based on their role.

**Happy managing! 🏍️💼**

