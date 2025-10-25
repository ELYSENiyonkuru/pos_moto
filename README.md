# POS MOTO - Motorbike Spare Parts POS System

A comprehensive Point of Sale (POS) system built for motorbike spare parts businesses with inventory management, sales tracking, purchasing, reporting, and QR code scanning capabilities.

## 🚀 Features

### Core Modules
- **Dashboard** - Real-time business overview with key metrics
- **Inventory Management** - Product catalog with categories, stock tracking, and low-stock alerts
- **Sales Management** - POS interface with QR code scanning for quick checkout
- **Purchase Management** - Track supplier purchases and auto-update inventory
- **Reporting** - Sales reports, inventory analysis, and profit calculations
- **User Management** - Role-based access control (Admin, Manager, Cashier)

### Key Capabilities
- 📱 **QR Code Scanning** - Scan products for quick inventory input and sales
- 🔐 **Authentication & Authorization** - Secure JWT-based auth with role permissions
- 📊 **Real-time Dashboard** - Live sales metrics and inventory status
- 📈 **Comprehensive Reports** - Sales, inventory, and profit analysis
- 💰 **Multi-Payment Support** - Cash, card, and transfer payment methods
- 🏪 **Supplier Management** - Track suppliers and purchase orders
- 📦 **Stock Management** - Automatic stock updates on sales and purchases
- 📱 **Mobile Responsive** - Works seamlessly on desktop, tablet, and mobile

## 🛠️ Technology Stack

### Backend
- **Node.js** with Express.js
- **MySQL** database
- **JWT** for authentication
- **bcryptjs** for password hashing
- **QRCode** library for QR generation
- **CORS** enabled for frontend communication

### Frontend
- **Next.js 14** (React framework)
- **React Bootstrap** for UI components
- **Axios** for API calls
- **html5-qrcode** for QR scanning
- **qrcode.react** for QR generation
- **React Icons** for icons

## 📋 Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (v14 or higher)
- **MySQL** (v5.7 or higher)
- **npm** or **yarn**
- **XAMPP** (optional, for easy MySQL setup)

## 🔧 Installation

### 1. Clone or Navigate to Project Directory
```bash
cd C:\xampp\htdocs\pos_moto
```

### 2. Database Setup

#### Option A: Using XAMPP
1. Start XAMPP and ensure MySQL is running
2. Open phpMyAdmin (http://localhost/phpmyadmin)
3. Create a new database named `pos_moto`

#### Option B: Using MySQL Command Line
```bash
mysql -u root -p
CREATE DATABASE pos_moto;
exit;
```

### 3. Backend Setup

```bash
# Navigate to backend directory
cd backend

# Install dependencies
npm install

# Configure environment (already created as .env)
# Edit .env file if needed to match your MySQL credentials
# Default settings:
# DB_HOST=localhost
# DB_USER=root
# DB_PASSWORD=
# DB_NAME=pos_moto

# Start the backend server
npm run dev
```

The backend server will start on **http://localhost:5000**

The database tables will be automatically created on first run.

### 4. Frontend Setup

Open a new terminal/command prompt:

```bash
# Navigate to frontend directory
cd C:\xampp\htdocs\pos_moto\frontend

# Install dependencies
npm install

# Start the development server
npm run dev
```

The frontend application will start on **http://localhost:3000**

## 🎯 Usage

### First-Time Setup

1. **Access the Application**
   - Open your browser and navigate to http://localhost:3000
   - You'll be redirected to the login page

2. **Create First Admin User**
   - Since this is the first run, you need to create an admin user manually
   - You can use the API endpoint or create directly via database

#### Create Admin via API (Recommended):
Use Postman or curl to make a POST request:
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "email": "admin@posmoto.com",
    "password": "admin123",
    "full_name": "System Administrator",
    "role": "admin"
  }'
```

#### Or Create Admin via MySQL:
```sql
USE pos_moto;

INSERT INTO users (username, email, password, full_name, role) VALUES 
('admin', 'admin@posmoto.com', '$2a$10$YourHashedPasswordHere', 'System Administrator', 'admin');
```

3. **Login**
   - Use the credentials you just created
   - Default example: username: `admin`, password: `admin123`

### Using the System

#### 1. Dashboard
- View today's sales and monthly performance
- Monitor low stock items
- See recent transactions and top-selling products

#### 2. Categories Management
- Go to Inventory → Categories
- Add product categories (e.g., "Engine Parts", "Brake System", "Tires")
- Edit or delete categories as needed

#### 3. Suppliers Management
- Go to Inventory → Suppliers
- Add supplier information
- Include contact details for easy reference

#### 4. Products Management
- Go to Inventory → Products
- Click "Add Product" to create new products
- Fill in:
  - SKU (auto-generated)
  - Product name
  - Category
  - Cost price
  - Selling price
  - Initial stock quantity
- Generate QR codes for products
- Scan QR codes to quickly find products

#### 5. Making Sales
- Go to Sales → "New Sale"
- Add products by:
  - Scanning QR code
  - Entering SKU/Barcode
  - Searching by name
- Adjust quantities and prices if needed
- Add customer details (optional)
- Apply discounts and tax
- Select payment method
- Complete the sale

#### 6. Recording Purchases
- Go to Purchases → "New Purchase"
- Select supplier
- Add products using QR scan or manual entry
- Enter quantities and cost prices
- Set payment status
- Submit to automatically update inventory

#### 7. Reports
- Go to Reports to view:
  - Sales summary and trends
  - Profit analysis
  - Inventory valuation
  - Low stock alerts
  - Category-wise inventory
- Filter by date range for specific periods

#### 8. User Management (Admin/Manager only)
- Go to Users
- Create new user accounts
- Assign roles:
  - **Admin**: Full access
  - **Manager**: All except user management
  - **Cashier**: Sales and basic inventory access
- Deactivate users when needed

## 📱 QR Code Features

### Generating QR Codes
1. Go to Products page
2. Click QR icon next to any product
3. QR code displays the product SKU/barcode
4. Print or save for labeling products

### Scanning QR Codes
- **In Sales**: Click "Scan QR" button to add products to cart
- **In Purchases**: Scan to quickly add items to purchase order
- **In Products**: Scan to search and view product details

## 🔐 User Roles & Permissions

### Admin
- Full system access
- User management
- Delete transactions
- Access all reports including profit

### Manager
- Manage products, categories, suppliers
- Create purchases
- View all reports
- Cannot manage users or delete transactions

### Cashier
- Process sales
- View products and inventory
- Basic reports access
- Limited editing capabilities

## 📊 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login
- `GET /api/auth/me` - Get current user
- `PUT /api/auth/password` - Update password

### Products
- `GET /api/products` - Get all products
- `GET /api/products/:id` - Get product by ID
- `GET /api/products/scan/:code` - Get product by SKU/barcode
- `POST /api/products` - Create product
- `PUT /api/products/:id` - Update product
- `DELETE /api/products/:id` - Delete product
- `GET /api/products/:id/qrcode` - Generate QR code

### Sales
- `GET /api/sales` - Get all sales
- `GET /api/sales/:id` - Get sale by ID
- `POST /api/sales` - Create sale
- `GET /api/sales/:id/qrcode` - Generate receipt QR
- `DELETE /api/sales/:id` - Delete sale

### Purchases
- `GET /api/purchases` - Get all purchases
- `GET /api/purchases/:id` - Get purchase by ID
- `POST /api/purchases` - Create purchase
- `PUT /api/purchases/:id/payment` - Update payment status
- `DELETE /api/purchases/:id` - Delete purchase

### Reports
- `GET /api/reports/dashboard` - Dashboard statistics
- `GET /api/reports/sales` - Sales report
- `GET /api/reports/inventory` - Inventory report
- `GET /api/reports/profit` - Profit analysis

## 🔧 Configuration

### Backend Configuration (.env)
```env
PORT=5000
NODE_ENV=development

DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=pos_moto

JWT_SECRET=your_secret_key
JWT_EXPIRE=7d

CORS_ORIGIN=http://localhost:3000
```

### Frontend Configuration (.env.local)
```env
NEXT_PUBLIC_API_URL=http://localhost:5000/api
```

## 🚀 Production Deployment

### Backend
1. Set `NODE_ENV=production` in .env
2. Use a strong `JWT_SECRET`
3. Configure proper MySQL credentials
4. Use process manager like PM2:
   ```bash
   npm install -g pm2
   pm2 start server.js --name pos-moto-api
   ```

### Frontend
1. Build the production version:
   ```bash
   cd frontend
   npm run build
   npm start
   ```
2. Or deploy to Vercel/Netlify for automatic deployment

### Database
1. Backup regularly
2. Enable MySQL binary logging for point-in-time recovery
3. Set up proper user permissions
4. Use SSL connections in production

## 🐛 Troubleshooting

### Backend won't start
- Check if MySQL is running
- Verify database credentials in .env
- Ensure port 5000 is not in use
- Check logs in terminal

### Frontend won't connect to backend
- Verify backend is running on port 5000
- Check CORS settings
- Verify API_URL in frontend .env.local

### QR Scanner not working
- Ensure camera permissions are granted
- Use HTTPS in production (required for camera access)
- Try a different browser (Chrome recommended)

### Database connection errors
- Start XAMPP MySQL service
- Check MySQL is running on port 3306
- Verify database `pos_moto` exists
- Check user permissions

## 📝 Development

### Project Structure
```
pos_moto/
├── backend/
│   ├── config/          # Database configuration
│   ├── controllers/     # Route controllers
│   ├── middleware/      # Auth & error handling
│   ├── routes/          # API routes
│   ├── server.js        # Entry point
│   └── package.json
│
└── frontend/
    ├── components/      # Reusable components
    ├── pages/          # Next.js pages
    ├── styles/         # CSS files
    ├── utils/          # API helpers & auth
    └── package.json
```

### Adding New Features
1. Backend: Add route → controller → database query
2. Frontend: Create/update page → add API call → update UI
3. Test thoroughly before deployment

## 📄 License

This project is created for educational and business purposes.

## 👨‍💻 Support

For issues or questions:
1. Check the troubleshooting section
2. Review API documentation
3. Check browser console for errors
4. Verify all services are running

## 🎉 Acknowledgments

Built with modern web technologies to provide a robust POS solution for motorbike spare parts businesses.

---

**Ready to manage your motorbike spare parts business efficiently!** 🏍️

