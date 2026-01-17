# SQL Assignment: [Booking System](https://brindle-goal-102.notion.site/SQL-Assignment-Booking-System-2ea46b36b2e9808aa17dd6050ae92eb9)

## Objective

In this assignment, you will practice:

- Creating tables
- Inserting seed data
- Writing basic SQL queries
- Understanding `SELECT`, `WHERE`, `JOIN`, `COUNT`, `GROUP BY`

You will run **only SQL commands** inside the **Neon SQL Editor**.

No backend or frontend is required.

---

## Tech Stack

- **Database**: PostgreSQL
- **Editor**: Neon SQL Editor

---

## Database Schema

We are building a **simple booking system** where users can book events.

### Entities

1. **users** – people using the platform
2. **events** – events that can be booked
3. **bookings** – mapping between users and events
- don’t forget to create the Primary Key

---

## 1. Create Tables

Run the following SQL **exactly in order**.

### users table

```sql

    name
    email //unique

```

---

### events table

```sql

    title
    location
    price //int

```

---

### bookings table

```sql

    user_id, //ref
    event_idI, //ref
    booking_date //date

```

---

## Insert Seed Data

### Insert users

```sql
('Amit','amit@gmail.com'),
('Riya','riya@gmail.com'),
('Kunal','kunal@gmail.com'),
('Sneha','sneha@gmail.com');
```

---

### Insert events

```sql
('Music Concert','Delhi',2000),
('Tech Conference','Bangalore',3000),
('Startup Meetup','Mumbai',1000);
```

---

### Insert bookings

```sql
(1,1,'2025-01-10'),
(1,2,'2025-01-12'),
(2,1,'2025-01-11'),
(3,3,'2025-01-15');
```

---

## 3. Assignment Queries

Write **SQL queries only** for the following questions.

---

### Q1. Get all users

**Expected Output**

| id | name | email |
| --- | --- | --- |
| 1 | Amit | amit@gmail.com |
| 2 | Riya | riya@gmail.com |
| 3 | Kunal | kunal@gmail.com |
| 4 | Sneha | sneha@gmail.com |

---

### Q2. Get all events happening in **Delhi**

**Expected Output**

| id | title | location | price |
| --- | --- | --- | --- |
| 1 | Music Concert | Delhi | 2000 |

---

### Q3. Find all bookings done by **Amit**

**Expected Output**

| booking_id | event_title | booking_date |
| --- | --- | --- |
| 1 | Music Concert | 2025-01-10 |
| 2 | Tech Conference | 2025-01-12 |

---

### Q4. List all users who have **never booked any event**

**Expected Output**

name

---

Sneha

---

---

### Q5. Count total bookings for each event

**Expected Output**

| title | total_bookings |
| --- | --- |
| Music Concert | 2 |
| Tech Conference | 1 |
| Startup Meetup | 1 |

---

### Q6. Find users who booked events costing **more than 1500**

**Expected Output**

name

---

Amit

---

Riya

---

---

### Q7. Show all bookings with user name and event title

**Expected Output**

| user_name | event_title | booking_date |
| --- | --- | --- |
| Amit | Music Concert | 2025-01-10 |
| Amit | Tech Conference | 2025-01-12 |
| Riya | Music Concert | 2025-01-11 |
| Kunal | Startup Meetup | 2025-01-15 |

# PART 2: TypeScript Practice

## Objective

Practice core TypeScript concepts:

- `interface`
- `type`
- `enum`
- Optional & readonly properties
- Arrays of typed objects
- Basic type safety

You **must NOT use any database or API**.

All data should be stored in **in-memory variables**.

---

## Context: Booking Application

You are working on a **booking application**.

You will define **TypeScript types** to represent users, events, and bookings.

---

## Question 1: Create an `enum` for Booking Status

### Task

Create an `enum` called `BookingStatus` with the following values:

- `PENDING`
- `CONFIRMED`
- `CANCELLED`

---

## Question 2: Create a `User` interface

### Requirements

Create an `interface` called `User` with:

| Property | Type | Required |
| --- | --- | --- |
| id | number | ✅ |
| name | string | ✅ |
| email | string | ✅ |
| isActive | boolean | ❌ (optional) |

---

## Question 3: Create an `Event` type

### Requirements

Create a `type` called `Event` with:

| Property | Type |
| --- | --- |
| id | number |
| title | string |
| location | string |
| price | number |
| isPaid | boolean |

---

## Question 4: Create a `Booking` interface using previous types

### Requirements

Create an `interface` called `Booking` that:

- Uses `User` for the user
- Uses `Event` for the event
- Uses `BookingStatus` enum for status
- Has a `bookingDate` of type `Date`

---

## Question 5: Create in-memory data using the above types

### Task

1. Create an **array of users**
2. Create an **array of events**
3. Create an **array of bookings**

### Rules

- All arrays must be **strongly typed**
- At least:
    - 2 users
    - 2 events
    - 2 bookings
- Booking must reference user & event objects
- TypeScript should show **no type errors**

TASK: MAKE A FUNCTION THAT RETURNS CONFIRM BOOKING AT THE END