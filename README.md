# 🍽️ FoodBridge Platform

## 📌 Overview

**FoodBridge** is a comprehensive full-stack web application designed to connect food donors with receivers, helping reduce food waste and combat food insecurity.

The platform leverages modern web technologies to deliver a seamless and user-friendly experience for managing food donations and requests in real time.

### ✨ Key Capabilities
- Real-time communication between donors and receivers  
- Notification system for updates and alerts  
- User ratings and reviews for trust and accountability  
- Favorites list for quick access  
- Admin dashboard for platform management  
- NGO integration for large-scale food distribution  
- Recurring donation management system  

---

## 🚀 Technology Stack

| Component        | Technology              | Version |
|-----------------|------------------------|---------|
| Frontend        | React (Vite)           | Latest  |
| Styling         | Tailwind CSS           | Latest  |
| Backend         | Node.js + Express      | v14+    |
| Database        | MongoDB                | Latest  |
| Real-time       | Socket.io              | Latest  |
| Authentication  | JWT                    | -       |

---

## ⚙️ System Requirements

- Node.js (v16 or higher)  
- MongoDB (v5.0 or higher) running on `mongodb://localhost:27017`  
- npm (v7+) or yarn (v1.22+)  
- OS: Windows / macOS / Linux  
- RAM: Minimum 2 GB  
- Disk Space: Minimum 500 MB  

---

## 📂 Project Architecture

```
FoodBridge/
├── backend/               # Express API server
│   ├── models/           # Database schemas
│   ├── routes/           # API routes
│   ├── middleware/       # Auth & utilities
│   ├── uploads/          # Image storage
│   └── server.js         # Entry point
└── frontend/             # React application
    ├── src/
    │   ├── components/   # UI components
    │   ├── pages/        # Pages
    │   ├── assets/       # Static assets
    │   └── main.jsx      # Entry point
    └── public/
```

---

## 🛠️ Installation & Setup

### ✅ Prerequisites Check

```bash
node --version
npm --version
mongosh --eval "db.runCommand({ ping: 1 })"
```

---

### 🔧 Backend Setup

```bash
cd backend
npm install
```

Create `.env` file in `backend/`:

```env
MONGO_URI=mongodb://localhost:27017/foodbridge
JWT_SECRET=your_secure_jwt_secret_here
PORT=5000
UPLOAD_DIR=./uploads
```

> ⚠️ Do not commit `.env` files to GitHub.

Start server:

```bash
npm run dev
```

Server runs on:
```
http://localhost:5000
```

---

### 🌐 Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

Open:
```
http://localhost:5173
```

---

## 🛠️ Troubleshooting

### 🔴 Backend Issues

**MongoDB Connection Error**
- Ensure MongoDB is running  
- Run:
```bash
mongosh
db.runCommand({ ping: 1 })
```

**Port Already in Use**
```bash
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

**Dependencies Error**
```bash
npm cache clean --force
npm install
```

---

### 🔵 Frontend Issues

**Failed to Fetch**
- Ensure backend is running on port 5000  
- Check browser console  

**Port Conflict**
```bash
npm run dev -- --port 3000
```

---

### 💡 General Tips

- Keep both frontend and backend running  
- Restart after `.env` changes  
- Check browser console + terminal logs  

---

## ✨ Platform Features

### 🔐 Core Features
- JWT-based Authentication  
- Role-Based Access (Donor, Receiver, Admin, NGO)  
- Real-time Chat (Socket.io)  
- Notifications System  

### 🍱 Donor Features
- Create/manage donations  
- QR code generation  
- Image uploads  
- Leaderboard ranking  
- Recurring donations  

### 📦 Receiver Features
- Browse donations  
- Request food  
- Rate & review  
- Favorites list  

### 🏢 NGO Features
- Bulk donation handling  
- Dashboard & reporting  

### 🛠️ Admin Features
- User management  
- Analytics & reports  
- Content moderation  

---

## 📡 API Overview

### Authentication
```
POST   /api/auth/signup
POST   /api/auth/login
POST   /api/auth/logout
```

### Donations
```
GET    /api/donations
POST   /api/donations
GET    /api/donations/:id
PUT    /api/donations/:id
DELETE /api/donations/:id
```

### Chat
```
GET    /api/chat/:userId
POST   /api/chat
```

### Notifications
```
GET    /api/notifications
PUT    /api/notifications/:id
```

---

## 🧑‍💻 Development Guidelines

### Code Practices
- Follow ESLint standards  
- Validate inputs  
- Use environment variables  
- Maintain clean naming conventions  

### 🔒 Security
- Never expose secrets  
- Use HTTPS in production  
- Implement input validation  
- Keep dependencies updated  

### ⚡ Performance
- Use pagination  
- Optimize queries with indexing  
- Optimize image handling  

---

## 🤝 Contributing

1. Fork the repository  
2. Create a branch (`feature/your-feature`)  
3. Commit changes  
4. Push to GitHub  
5. Create a Pull Request  

---

## 🚀 Deployment

```bash
# Frontend
npm run build

# Backend
npm start
```

### Production Environment

```env
NODE_ENV=production
MONGO_URI=<production_uri>
JWT_SECRET=<secure_key>
PORT=5000
```

---

## 📞 Support

- Open a GitHub issue  
- Check troubleshooting section  
- Review documentation  

---

## 📜 License

Licensed under the MIT License.

---

## 📌 Changelog

### v1.0.0
- Initial release  
- Donation & request system  
- Real-time chat & notifications  
- Authentication & role management  
- Admin dashboard  
