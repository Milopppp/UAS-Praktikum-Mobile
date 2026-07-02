# Movie Ticketing Mobile App Project Specification

## Project Overview

### Project Name
Movie Ticketing Mobile Application

### Objective
Melakukan migrasi sistem Movie Ticketing berbasis web menjadi aplikasi mobile modern menggunakan Flutter dan Laravel REST API.

---

# Technology Stack

## Frontend
- Flutter 3.x
- Dart
- Dio
- Provider / Riverpod / Bloc

## Backend
- Laravel 12
- MySQL
- JWT/Sanctum
- REST API

---

# API Modules

## Authentication
- POST /api/v1/auth/register
- POST /api/v1/auth/login
- POST /api/v1/auth/logout
- GET /api/v1/me
- PATCH /api/v1/me

## Event Catalogue
- GET /api/v1/categories
- GET /api/v1/events
- GET /api/v1/events/{id}

## Orders
- POST /api/v1/orders
- GET /api/v1/orders
- GET /api/v1/orders/{id}
- POST /api/v1/orders/{id}/cancel
- POST /api/v1/orders/{id}/pay

## Tickets
- GET /api/v1/tickets
- GET /api/v1/tickets/{id}

---

# Project Milestones

## Phase 1 – Requirement Analysis (Week 1)
- Requirement Gathering
- Feature Mapping
- Use Case Diagram
- ERD Draft
- API Review

## Phase 2 – System Design (Week 2)
- Database Design
- API Contract
- UI/UX Wireframe
- Navigation Flow

## Phase 3 – Backend Development (Week 3–4)
- Authentication API
- Profile API
- Event API
- Order API
- Ticket API

## Phase 4 – Mobile Development (Week 4–6)
- Authentication UI
- Home UI
- Event Module
- Checkout Module
- Ticket Module
- Profile Module

## Phase 5 – Integration (Week 7)
- API Integration
- State Management
- Error Handling

## Phase 6 – Testing (Week 8)
- Unit Testing
- Integration Testing
- UAT

## Phase 7 – Deployment (Week 9)
- Backend Deployment
- APK Release

---

# Team Distribution (3 Developers)

## Developer 1
Backend Engineer
- Laravel API
- Database
- Authentication
- Orders

## Developer 2
Flutter Developer
- Login/Register
- Home
- Event Catalogue

## Developer 3
Flutter Developer
- Checkout
- Ticket
- Profile
- Testing

---

# Success Criteria

- Semua endpoint berjalan.
- Semua fitur web termigrasi ke mobile.
- JWT Authentication berfungsi.
- QR Ticket berjalan.
- Deployment berhasil.
