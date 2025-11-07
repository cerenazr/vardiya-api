# 🧩 Vardiya API – Ruby on Rails Backend

This repository contains the **backend API** for the *Vardiya Flow* project —  
a modern SaaS-style **shift management system** built with **Ruby on Rails 8**.

The API provides all business logic and data services for managing shifts, employee assignments, leaves, and availability tracking.  
It communicates with the frontend (Lovable-based React app) through a secure RESTful structure.

---

## 🎯 Project Overview

Vardiya API was developed as part of the *Software Development and Testing (SDP)* course at **Samsun University**,  
focusing on the design, development, and testing of scalable backend systems.

The project follows clean architecture principles with a layered design that separates authentication, business logic, and data access.

---

## ⚙️ Features

- 🔐 **JWT-based Authentication** for Admins and Employees  
- 👥 **Role Management** (Admin & Employee permissions)  
- 🕒 **Shift CRUD Operations** (Create / Update / Delete / Assign)  
- 📅 **Availability & Leave Request Flow**  
- 🧾 **API Versioning** (`/api/v1/`)  
- ✅ **Validation and Error Handling** via ActiveModel::Validations  
- 🌐 **CORS & Cross-origin Security** configuration for frontend access  

---

## 🧰 Tech Stack

| Technology | Purpose |
|-------------|----------|
| **Ruby on Rails 8** | Web application framework |
| **PostgreSQL** | Relational database |
| **Active Record** | ORM for model–database mapping |
| **RSpec** | Unit and integration testing |
| **Postman** | Manual API testing and documentation |
| **CORS / JWT** | Secure client–server communication |

---

## 🚀 Setup & Installation

```bash
# Clone the repository
git clone https://github.com/cerenazr/vardiya-api.git
cd vardiya-api

# Install dependencies
bundle install

# Database setup
rails db:create db:migrate db:seed

# Start the server
rails s
The API will run by default at:
👉 http://localhost:3000/api/v1

🔗 API Endpoints (Examples)
Method	Endpoint	Description
POST	/api/v1/auth/login	User login and token generation
GET	/api/v1/employees	List all employees
POST	/api/v1/shifts	Create a new shift
PUT	/api/v1/shifts/:id	Update existing shift
DELETE	/api/v1/shifts/:id	Delete shift

🧠 Learning Outcomes
This project demonstrates:

How to structure a scalable Ruby on Rails API project

Secure authentication and role-based access management

Integration between backend and frontend through RESTful APIs

Practical test automation via Postman and RSpec

It serves as the backend foundation for the full-stack system consisting of:

Frontend: Vardiya Flow (React + Lovable)

E2E Tests: Vardiya Flow – Cypress Suite

🙏 Acknowledgements
Special thanks to
Nurettin Şenyer and Ömer Durmuş
for their guidance and continuous support during the development and testing phases of this project.

👩‍💻 Author
Ceren Azar
Software Engineering Student @ Samsun University
🧪 Course: Software Development and Testing (SDP), 2025
