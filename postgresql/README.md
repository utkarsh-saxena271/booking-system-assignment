# SQL Booking System Assignment

This project contains SQL queries for a simple **Booking System** implemented using **PostgreSQL**.

The goal of this assignment is to practice core SQL concepts such as:
- Table creation
- Relationships using foreign keys
- Inserting seed data
- Writing queries using `SELECT`, `WHERE`, `JOIN`, `GROUP BY`, and `COUNT`

---

## 🛠 Tech Stack
- Database: PostgreSQL
- Editor: Neon SQL Editor

---

## 📦 Database Schema

### Users
- `id` (Primary Key)
- `name`
- `email` (unique)

### Events
- `id` (Primary Key)
- `title`
- `location`
- `price`

### Bookings
- `id` (Primary Key)
- `user_id` (Foreign Key → users.id)
- `event_id` (Foreign Key → events.id)
- `booking_date`

---

## 🌱 Seed Data

The database is populated with:
- 4 users
- 3 events
- 4 bookings linking users to events

This data is used to validate all queries in the assignment.

---

## 🧪 Queries Implemented

1. Fetch all users  
2. Fetch all events happening in Delhi  
3. Fetch all bookings done by a specific user  
4. List users who have never booked any event  
5. Count total bookings for each event  
6. Find users who booked events costing more than a given price  
7. Show all bookings with user name, event title, and booking date  

Each query matches the expected output defined in the assignment.

---

## ✅ Notes
- All queries are written using standard SQL
- No backend or frontend is involved
- Designed to be run directly in the Neon SQL Editor

---

## 📌 Purpose
This assignment demonstrates a solid understanding of relational database design and basic SQL querying.