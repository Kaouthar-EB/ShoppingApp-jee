# 🛍️ LuxeShop - Modern E-Commerce Application

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Java](https://img.shields.io/badge/Java-17-orange)
![Docker](https://img.shields.io/badge/Docker-Ready-blue)
![Status](https://img.shields.io/badge/Status-Active-brightgreen)

A premium, full-featured e-commerce web application designed with a focus on modern aesthetics (Shop.app style) and robust backend engineering. Built with **Jakarta EE**, **MySQL**, and **Vanilla JavaScript**, this project demonstrates a clean, component-based architecture without relying on heavy frontend frameworks.

## ✨ Key Features

### 🎨 User Interface & Experience
- **Premium Aesthetic**: Clean, white-space dominant design inspired by modern e-commerce giants.
- **Glassmorphism Effects**: Subtle transparency and blur effects for headers and modals.
- **Responsive Design**: Fully optimized for desktop, tablet, and mobile devices.
- **Dynamic Interaction**: Smooth fade-in animations and hover states.

### 🛒 E-Commerce Functionality
- **Product Discovery**: 
  - Dynamic Search Bar (Debounced).
  - Category Filtering (Electronics, Fashion, Home, Gaming, etc.).
- **Product Details**: Rich, modal-based product views without leaving the page.
- **Shopping Cart**: Real-time cart management (add, remove, total calculation).
- **Favorites System**: Wishlist functionality with heart icons (requires login).

### 🔐 Authentication & Security
- **User Accounts**: Full Registration and Login system.
- **Secure Access**: Protected actions (Add to Cart, Favorites) redirect to login.
- **Session Management**: Persistent user states.

---

## 🛠️ Technology Stack

| Component | Technology |
|-----------|------------|
| **Backend** | Java 17, Jakarta EE 10 (Servlets), SQLite / MySQL |
| **Database** | MySQL 8.0 |
| **Frontend** | HTML5, CSS3 (Custom Properties), Vanilla JavaScript (ES6+) |
| **Build Tool** | Maven |
| **Containerization** | Docker & Docker Compose |
| **Server** | Apache Tomcat 10 |

---

## 🚀 Getting Started

### Prerequisites
- **Docker Desktop** (Recommended)
- OR **Java 17** + **Maven** + **MySQL Server**

### Option 1: Quick Start with Docker (Recommended)
You don't need Java or MySQL installed locally.

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/ShoppingApp.git
   cd ShoppingApp
   ```

2. **Run with Docker Compose**:
   ```bash
   docker-compose up --build
   ```
   *This command compiles the Java code, builds the WAR file, sets up the MySQL database with seed data, and starts the Tomcat server.*

3. **Access the Application**:
   Open [http://localhost:8080/ShoppingApp](http://localhost:8080/ShoppingApp) in your browser.

### Option 2: Manual Setup (XAMPP / Local Tomcat)

1. **Database Setup**:
   - Start MySQL.
   - Run the SQL script located at `init.sql` to create the `shopping_db` and seed data.
   - *Note: Check `src/main/resources/db.properties` or environment variables for credentials.*

2. **Build the Application**:
   ```bash
   mvn clean package
   ```

3. **Deploy**:
   - Copy `target/ShoppingApp.war` to your Tomcat `webapps` directory.
   - Start Tomcat.

---

## 🔌 API Documentation

The application exposes a RESTful JSON API.

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/articles` | Get all products. Supports `q` (search) and `category` query params. |
| `POST` | `/api/auth` | Handle `login` and `register` actions. |
| `GET` | `/api/favorites` | Get favorites for a specific `userId`. |
| `POST` | `/api/favorites` | Toggle favorite status (`add` or `remove`). |

---

## 📂 Project Structure

```
ShoppingApp/
├── src/
│   ├── main/
│   │   ├── java/org/example/
│   │   │   ├── controller/   # Servlets (API Endpoints)
│   │   │   ├── dao/          # Data Access Objects (DB Interaction)
│   │   │   ├── model/        # POJOs (Article, User)
│   │   │   └── util/         # DB Connection Helpers
│   │   ├── webapp/           # Frontend Assets
│   │   │   ├── css/          # Global Styles
│   │   │   ├── js/           # Application Logic
│   │   │   └── index.html    # Entry Point
├── init.sql                  # Database Schema & Seed Data
├── Dockerfile                # Multi-stage build definition
├── docker-compose.yml        # Service orchestration
└── pom.xml                   # Maven dependencies
```

---

## 📸 Screenshots

![alt text](image.png)
![alt text](image-1.png)
![alt text](image-2.png)
![alt text](image-4.png)
![alt text](image-3.png)
![alt text](image-5.png)
![alt text](image-6.png)
---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
