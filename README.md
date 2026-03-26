# FoodBridge Platform

## Overview

**FoodBridge** is a comprehensive full-stack web application designed to create meaningful connections between food donors and receivers, with a mission to effectively reduce food waste and combat food insecurity. The platform leverages modern web technologies to provide a seamless, user-friendly experience for managing food donations and requests in real-time.

### Key Capabilities
- Real-time communication between donors and receivers
- Comprehensive notification system for updates and alerts
- User ratings and reviews for trust and accountability
- Persistent favorites list for quick access
- Admin dashboard for platform management
- NGO integration for large-scale food distribution
- Recurring donation management system

## Technology Stack

| Component | Technology | Version |
|-----------|-----------|---------|
| **Frontend** | React with Vite | Latest |
| **Styling** | Tailwind CSS | Latest |
| **Backend** | Node.js with Express | v14+ |
| **Database** | MongoDB | Latest |
| **Real-time** | Socket.io | Latest |
| **Authentication** | JWT (JSON Web Tokens) | - |

## System Requirements

- **Node.js**: v16 or higher
- **MongoDB**: Version 5.0 or higher, running on `localhost:27017`
- **Package Manager**: npm (v7+) or yarn (v1.22+)
- **Operating System**: Windows, macOS, or Linux
- **RAM**: Minimum 2 GB available
- **Disk Space**: Minimum 500 MB

## Project Architecture

```
FoodBridge/
├── backend/               # Node.js Express API server
│   ├── models/           # MongoDB data models
│   ├── routes/           # API endpoints
│   ├── middleware/       # Authentication and utilities
│   ├── uploads/          # File storage for images
│   └── server.js         # Application entry point
└── frontend/             # React Vite application
    ├── src/
    │   ├── components/   # Reusable UI components
    │   ├── pages/        # Page components
    │   ├── assets/       # Static assets
    │   └── main.jsx      # Application entry point
    └── public/           # Static files
```

## Installation & Setup Guide

### Prerequisites Verification

Before proceeding, ensure the following are installed and accessible:

```powershell
# Check Node.js installation
node --version

# Check npm installation
npm --version

# Verify MongoDB connection
mongosh --eval "db.runCommand({ping: 1})"
```

### Backend Configuration

#### Step 1: Navigate to Backend Directory
```bash
cd backend
```

#### Step 2: Install Dependencies
```bash
npm install
```

#### Step 3: Environment Configuration
Create a `.env` file in the `backend/` directory with the following required variables:

```env
# Database Configuration
MONGO_URI=mongodb://localhost:27017/foodbridge

# JWT Authentication
JWT_SECRET=your_secure_jwt_secret_here

# Server Configuration
PORT=5000

# Optional: File Upload Directory
UPLOAD_DIR=./uploads
```

**Security Note**: Use a strong, randomly generated JWT_SECRET in production. Never commit `.env` files to version control.

#### Step 4: Start Backend Server
```bash
# Development mode with auto-reload
npm run dev

# Production mode
npm start
```

Expected output:
```
MongoDB connected at mongodb://localhost:27017/foodbridge
Server is running on http://localhost:5000
```

### Frontend Configuration

#### Step 1: Navigate to Frontend Directory
```bash
cd frontend
```

#### Step 2: Install Dependencies
```bash
npm install
```

#### Step 3: Start Development Server
```bash
npm run dev
```

Expected output:
```
VITE v8.0.0 ready in XXX ms
➜  Local:   http://localhost:5173/
```

#### Step 4: Access Application
Open your web browser and navigate to:
```
http://localhost:5173
```

## Troubleshooting Guide

### Backend Issues

#### MongoDB Connection Error
**Symptoms**: `MongoServerError`, `ECONNREFUSED`, or connection timeout

**Resolution**:
1. Verify MongoDB is running:
   ```powershell
   # Windows
   net start MongoDB
   
   # Or manually start MongoDB
   "C:\Program Files\MongoDB\Server\5.0\bin\mongod.exe"
   ```

2. Test connection:
   ```bash
   mongosh
   db.runCommand({ping: 1})
   ```

3. Verify connection string in `.env`:
   ```env
   MONGO_URI=mongodb://localhost:27017/foodbridge
   ```

#### Port Already in Use
**Symptoms**: `EADDRINUSE: address already in use :::5000`

**Resolution**:
```bash
# Change PORT in .env file
PORT=5001

# Or kill the process using the port (Windows)
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

#### Dependencies Installation Failure
**Symptoms**: `npm ERR!`, missing packages

**Resolution**:
```bash
# Clear npm cache
npm cache clean --force

# Remove node_modules and reinstall
rmdir /s /q node_modules
npm install
```

#### Server Not Responding
**Symptoms**: `Cannot GET /`, connection refused

**Resolution**:
1. Ensure backend server is running: `npm run dev`
2. Verify backend URL configuration in frontend
3. Check firewall settings allowing connections on port 5000
4. Review terminal output for error messages

---

### Frontend Issues

#### API Calls Failed or "Failed to Fetch" Error
**Symptoms**: Network errors in browser console, API requests failing

**Resolution**:
1. Verify backend server is running on `http://localhost:5000`
2. Check browser console for specific error messages
3. Verify CORS configuration in backend
4. Clear browser cache: `Ctrl+Shift+Delete`

#### Build or Module Errors
**Symptoms**: `Error: Cannot find module`, build failures

**Resolution**:
```bash
# Reinstall dependencies
npm install

# Clear npm cache
npm cache clean --force

# Verify Node.js version compatibility (v16+)
node --version
```

#### Port Conflicts
**Symptoms**: Port 5173 already in use

**Resolution**:
```bash
# Specify different port
npm run dev -- --port 3000
```

---

### General Troubleshooting Steps

| Issue | Diagnostic Command | Solution |
|-------|-------------------|----------|
| MongoDB not running | `mongosh` | Start MongoDB service |
| Node version incompatible | `node --version` | Upgrade to Node.js v16+ |
| Outdated dependencies | `npm list` | Run `npm update` or `npm install` |
| Both servers running | Check ports 5000, 5173 | Restart servers and clear browser cache |
| Environment variables missing | Check `.env` file | Create/update `.env` with required variables |

### Debug Mode

Enable detailed logging:
```bash
# Backend debug mode
DEBUG=* npm run dev

# Frontend debug mode (browser console)
# F12 → Console tab for real-time logs
```

## Platform Features

### Core Functionality
- ✅ **User Authentication & Authorization**: Secure JWT-based authentication system
- ✅ **Role-Based Access Control**: Support for Donor, Receiver, Admin, and NGO roles
- ✅ **Real-time Chat**: Instant messaging between users powered by Socket.io
- ✅ **Notification System**: Real-time alerts for donations, requests, and messages

### Donor Features
- Create and manage food donations
- QR code generation for donation tracking
- Image uploads for donation verification
- Leaderboard recognition for top donors
- Recurring donation scheduling
- Donation history and analytics

### Receiver Features
- Browse available donations in real-time
- Submit food requests
- Rate and review donations
- Maintain favorites list for quick access
- Notifications for new donation matches
- Request history tracking

### NGO Features
- Bulk donation management
- Organization dashboard
- Donation distribution coordination
- Impact metrics and reporting
- Administrative controls

### Admin Features
- User management and verification
- Platform analytics and reporting
- Report management system
- Content moderation
- System configuration

## API Documentation

### Core Endpoints

#### Authentication
```
POST   /api/auth/signup          - Register new user
POST   /api/auth/login           - User login
POST   /api/auth/logout          - User logout
```

#### Donations
```
GET    /api/donations            - List all donations
POST   /api/donations            - Create new donation
GET    /api/donations/:id        - Get donation details
PUT    /api/donations/:id        - Update donation
DELETE /api/donations/:id        - Delete donation
```

#### Chat
```
GET    /api/chat/:userId         - Get chat history
POST   /api/chat                 - Send message
```

#### Notifications
```
GET    /api/notifications        - Get user notifications
PUT    /api/notifications/:id    - Mark as read
```

For complete API documentation, refer to the individual route files in `backend/routes/`.

## Development Best Practices

### Code Standards
- Follow ESLint rules for code quality
- Implement error handling and validation
- Use environment variables for sensitive data
- Maintain consistent naming conventions

### Security Considerations
- Never commit `.env` files or sensitive credentials
- Use HTTPS in production
- Implement rate limiting for API endpoints
- Validate all user inputs server-side
- Keep dependencies updated

### Performance Optimization
- Implement pagination for large datasets
- Use database indexing for frequently queried fields
- Cache static assets in production
- Optimize image uploads and storage

## Contributing Guidelines

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Deployment

### Production Build
```bash
# Frontend
npm run build

# Backend
npm start
```

### Environment Variables for Production
```env
NODE_ENV=production
MONGO_URI=<production_mongodb_uri>
JWT_SECRET=<strong_random_secret>
PORT=5000
```

## Support & Contact

For issues, questions, or feature requests:
- Open an issue on GitHub
- Check existing documentation
- Review the troubleshooting guide

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Changelog

### Version 1.0.0 (Current)
- Initial platform release
- Core donation and request functionality
- Real-time chat and notifications
- User authentication and role-based access
- Admin dashboard
