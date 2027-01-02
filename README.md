# PadHouse | iPad Accessories E-Commerce Platform

**PadHouse** is a Palestinian e-commerce platform specializing in iPad accessories, designed to provide customers with a seamless online shopping experience through web and mobile applications.

The platform aims to simplify product discovery, shopping, and order management while providing administrators with tools to manage products, inventory, customers, and business operations.

🌐 **Website:** [padhouse.ps](https://padhouse-store-1.onrender.com)

---

## Overview

PadHouse is designed as an integrated e-commerce ecosystem consisting of:

- **Web Application:** A responsive shopping experience for browsing and purchasing products.
- **Mobile Application:** A Flutter-based application providing customers with mobile access to the store.
- **Backend API:** A centralized backend responsible for business logic, authentication, product management, and order processing.
- **Admin Dashboard:** Management tools for products, categories, inventory, orders, and business analytics.
- **AI Integration:** Google Gemini API integration to support AI-powered capabilities.

---

## Key Features

### Customer Experience
- Product catalog and category browsing.
- Product search and filtering.
- Detailed product information.
- Shopping cart and checkout.
- Wishlist management.
- Customer authentication and account management.
- Order placement and tracking.
- Notifications and order updates.

### Admin & Business Management
- Product and category management.
- Inventory and stock management.
- Order management and processing.
- Customer management.
- Sales analytics and reporting.
- Inventory insights and demand forecasting.

### AI Integration
- Google Gemini API integration.
- AI-powered capabilities to enhance the shopping experience.
- Intelligent assistance and business insights.

---

## Technology Stack

### Frontend – Web
- React.js 19
- TypeScript
- Vite
- Tailwind CSS 4
- Motion
- Lucide React

### Backend
- Node.js
- NestJS
- TypeScript
- Prisma ORM
- RESTful APIs

### Database
- PostgreSQL
- Prisma ORM

### Mobile Application
- Flutter
- Dart

### AI Integration
- Google Gemini API

### Development Tools
- Git & GitHub
- Postman
- Docker
- Figma

---

## System Architecture

PadHouse follows a multi-client architecture where both web and mobile applications communicate with a centralized backend API.

```text
                 PADHOUSE ECOSYSTEM
                         |
             +-----------+-----------+
             |                       |
        Web Application         Mobile Application
           React.js                  Flutter
             |                       |
             +-----------+-----------+
                         |
                    Backend API
                      NestJS
                         |
             +-----------+-----------+
             |                       |
          Database              AI Services
         PostgreSQL             Gemini API
             |
         Prisma ORM
```

---

## Project Goals

- Build a complete e-commerce experience tailored to the Palestinian market.
- Provide a consistent shopping experience across web and mobile platforms.
- Develop a scalable and maintainable backend architecture.
- Improve inventory and order management.
- Integrate AI capabilities to enhance customer experience and business operations.
- Provide administrators with useful business insights through analytics.

---

## Project Structure

The project is organized into separate applications and services:

```text
PadHouse/
│
├── frontend/       # React.js Web Application
│
├── backend/        # NestJS Backend API
│
├── mobile/         # Flutter Mobile Application
│
└── README.md
```

---

## Project Status

PadHouse is an ongoing development project. Its architecture and features continue to evolve as the platform grows.

---

## Developer

**Moath Hazeem**

MIS | Full-Stack Developer | AI & Automation

- [LinkedIn](https://linkedin.com/in/moathhazeem)
- [GitHub](https://github.com/Moathhazeem)
- [Behance](https://www.behance.net/moathhazeem)

---

<p align="center">
  Built with React.js, NestJS, Flutter, PostgreSQL, and AI technologies.
</p>
