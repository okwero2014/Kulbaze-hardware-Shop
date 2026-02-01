# BuildMart Hardware Shop - Complete System

A comprehensive mobile and web application for managing a hardware shop selling construction materials. Built with React, Node.js/Express, and PostgreSQL.

## 🏗️ System Overview

This system includes:
- **Mobile App Frontend** - Customer-facing mobile application
- **Web Admin Portal** - Administrative dashboard
- **REST API Backend** - Node.js/Express API server
- **PostgreSQL Database** - Relational database with complete schema

## 📋 Features

### Customer Mobile App
- Browse products by category
- Advanced search functionality
- Shopping cart management
- Order placement and tracking
- User authentication (register/login)
- Wishlist functionality
- Product reviews
- Push notifications

### Admin Portal
- Dashboard with analytics
- Product management (CRUD operations)
- Order management and fulfillment
- Customer management
- Inventory tracking
- Sales reports
- Low stock alerts
- Payment tracking

### Backend API
- RESTful API architecture
- JWT authentication
- Role-based access control (Admin/Customer)
- Inventory management
- Order processing with transactions
- M-Pesa payment integration ready
- Email notifications

## 🚀 Getting Started

### Prerequisites
- Node.js (v16 or higher)
- PostgreSQL (v13 or higher)
- npm or yarn

### Installation

1. **Clone the repository** (or extract files)

2. **Set up the database**
```bash
# Create database
createdb hardware_shop

# Run the schema
psql hardware_shop < database-schema.sql
```

3. **Configure environment**
```bash
# Copy environment template
cp .env.example .env

# Edit .env with your actual configuration
nano .env
```

4. **Install backend dependencies**
```bash
npm install
```

5. **Start the backend server**
```bash
# Development mode with auto-reload
npm run dev

# Production mode
npm start
```

The API will be available at `http://localhost:3000`

6. **Open the mobile app**
Open `mobile-app.html` in a web browser or serve it using:
```bash
# Using Python
python -m http.server 8080

# Using Node.js http-server
npx http-server -p 8080
```

7. **Open the admin portal**
Open `admin-portal.html` in a web browser or serve it on a different port:
```bash
npx http-server -p 8081
```

## 📁 Project Structure

```
hardware-shop/
├── backend-api.js          # Express.js API server
├── database-schema.sql     # PostgreSQL database schema
├── mobile-app.html         # Customer mobile app
├── admin-portal.html       # Admin web portal
├── package.json           # Node.js dependencies
├── .env.example           # Environment configuration template
└── README.md             # This file
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login

### Categories
- `GET /api/categories` - Get all categories
- `GET /api/categories/:id` - Get category by ID
- `POST /api/categories` - Create category (admin)

### Products
- `GET /api/products` - Get all products (with filters)
- `GET /api/products/:id` - Get product by ID
- `POST /api/products` - Create product (admin)
- `PUT /api/products/:id` - Update product (admin)

### Cart
- `GET /api/cart` - Get user cart
- `POST /api/cart` - Add to cart
- `PUT /api/cart/:id` - Update cart item
- `DELETE /api/cart/:id` - Remove from cart

### Orders
- `GET /api/orders` - Get user orders
- `GET /api/orders/:id` - Get order details
- `POST /api/orders` - Create order

### Admin
- `GET /api/admin/orders` - Get all orders
- `PUT /api/admin/orders/:id/status` - Update order status
- `GET /api/admin/dashboard` - Get dashboard statistics

## 🗄️ Database Schema

### Main Tables
- **users** - User accounts (customers and admins)
- **categories** - Product categories
- **products** - Product catalog
- **customers** - Customer profiles
- **orders** - Order records
- **order_items** - Order line items
- **cart** - Shopping cart items
- **wishlist** - User wishlists
- **reviews** - Product reviews
- **inventory_transactions** - Stock movements
- **notifications** - User notifications
- **promotions** - Promotional campaigns

## 🔐 Security Features

- Password hashing with bcrypt
- JWT token-based authentication
- Role-based access control
- SQL injection prevention
- CORS configuration
- Environment variable protection

## 💳 Payment Integration

The system is prepared for M-Pesa integration (Kenya's mobile money platform):
- Configure M-Pesa credentials in `.env`
- API endpoints ready for payment callbacks
- Payment status tracking in orders

## 📱 Mobile App Features

- Responsive design (mobile-first)
- Smooth animations and transitions
- Intuitive navigation
- Real-time cart updates
- Category browsing
- Product search
- User authentication

## 💼 Admin Portal Features

- Comprehensive dashboard
- Product management with image support
- Order processing workflow
- Customer database
- Inventory tracking
- Sales analytics
- Low stock alerts

## 🎨 Design Highlights

### Mobile App
- Bold, modern design with gradient accents
- Orange and blue color scheme
- Custom fonts (Archivo, Space Mono)
- Smooth animations
- Card-based layout
- Bottom navigation

### Admin Portal
- Professional dashboard design
- Dark sidebar with light content
- Gradient statistics cards
- Clean table layouts
- Modern form inputs
- Responsive grid system

## 🔄 API Integration

To connect the frontend to the backend:

1. Update the `API_URL` constant in both HTML files:
```javascript
const API_URL = 'http://your-server-url:3000/api';
```

2. Uncomment API calls in the frontend code
3. Remove sample data and use real API responses

## 📊 Sample Data

The database schema includes sample data:
- 8 product categories
- 6 sample products
- 2 sample users (1 admin, 1 customer)

## 🚀 Deployment

### Backend Deployment (Example: Heroku)
```bash
heroku create your-app-name
heroku addons:create heroku-postgresql:hobby-dev
git push heroku main
```

### Frontend Deployment
- Deploy HTML files to any static hosting service (Netlify, Vercel, GitHub Pages)
- Update API_URL to point to your production backend

## 🔧 Customization

### Adding New Features
1. Update database schema as needed
2. Add API endpoints in `backend-api.js`
3. Update frontend components
4. Test thoroughly

### Branding
- Update logo text in headers
- Change color scheme in CSS variables
- Replace placeholder emojis with actual images
- Customize fonts

## 📝 Environment Variables

Key variables to configure:
- `DB_*` - Database connection details
- `JWT_SECRET` - Token signing secret
- `MPESA_*` - M-Pesa payment credentials
- `SMTP_*` - Email notification settings

## 🐛 Troubleshooting

### Database Connection Issues
- Verify PostgreSQL is running
- Check database credentials in `.env`
- Ensure database exists

### API Errors
- Check server logs
- Verify JWT token is being sent
- Ensure CORS is properly configured

### Frontend Not Loading
- Check browser console for errors
- Verify API_URL is correct
- Ensure backend is running

## 📚 Technologies Used

### Frontend
- React 18
- Vanilla CSS with CSS Variables
- Google Fonts

### Backend
- Node.js
- Express.js
- PostgreSQL
- bcrypt
- jsonwebtoken

## 🤝 Contributing

To contribute:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is provided as-is for educational and commercial use.

## 🆘 Support

For issues or questions:
- Check the troubleshooting section
- Review API documentation
- Check database schema

## 🎯 Future Enhancements

Potential improvements:
- Image upload functionality
- Advanced analytics dashboard
- SMS notifications
- Delivery tracking
- Multi-language support
- Mobile app (React Native version)
- Product recommendations
- Loyalty program
- Bulk order discounts
- Supplier management

## 📈 Performance Optimization

- Database indexes on frequently queried columns
- Pagination for large datasets
- Caching strategies
- Image optimization
- API response compression

---

**BuildMart Hardware Shop** - Complete solution for construction materials retail
