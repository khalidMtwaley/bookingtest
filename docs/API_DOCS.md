# API Documentation (MockAPI)

The backend is built using two MockAPI projects to simulate microservices:

1. **Users & Businesses Service**
2. **Classes & Bookings Service**

All endpoints return and accept JSON.

---

## 1. Users & Businesses Service

**Base URL:**

```text
https://691cdcfe3aaeed735c926788.mockapi.io/test/api
```
use Email :  khalid@test.com" 
password :  "12345678"   for log in
### 1.1 `GET /users`

Returns the full list of users.

**Example:**

```http
GET /users
```

**Response:**

```json
[
  {
    "id": "1",
    "name": "Khalid",
    "email": "khalid@test.com",
    "password": "12345678",
    "role": "customer",
    "credits": 100,
    "lat": 30.052,
    "lng": 31.233
  }
]
```

---

### 1.2 `GET /users?email=...`  (Login)

Used for login. The app queries by `email`, then checks the password on the client side (prototype‑only, not for production).

**Example:**

```http
GET /users?email=khalid@test.com
```

**Response:**

```json
[ { "id": "1", "email": "khalid@test.com", "...": "..." } ]
```

If the list is empty → email not found.

---

### 1.3 `POST /users`  (Signup)

Creates a new user (customer or business).

**Request body:**

```json
{
  "name": "New User",
  "email": "new@test.com",
  "password": "12345678",
  "role": "customer",
  "credits": 0
}
```

---

### 1.4 `PUT /users/{id}`  (Update credits)

Used when a booking is created to deduct credits.

**Request body:**

```json
{
  "credits": 80
}
```

---

### 1.5 `GET /businesses`

Returns all businesses.

```http
GET /businesses
```

**Response:**

```json
[
  {
    "id": "1",
    "name": "FitLife Training Center",
    "address": "Nasr City, Cairo",
    "lat": 30.0575,
    "lng": 31.2461,
    "ownerEmail": "business@test.com"
  }
]
```

---

## 2. Classes & Bookings Service

**Base URL:**

```text
https://691ce96bd58e64bf0d34611f.mockapi.io/api
```

---

### 2.1 `GET /classes`

Returns all classes.

```http
GET /classes
```

---

### 2.2 `GET /classes?businessId=...`

Returns classes for a specific business.

```http
GET /classes?businessId=1
```

**Response:**

```json
[
  {
    "id": "1",
    "businessId": "1",
    "title": "Morning Yoga Session",
    "description": "A relaxing 60-minute yoga class",
    "capacity": 15,
    "price": 50,
    "start_time": "2025-11-20T09:00:00",
    "end_time": "2025-11-20T10:00:00"
  }
]
```

---

### 2.3 `POST /classes`  (Business portal)

Allows a business owner to create a class.

```json
{
  "businessId": "1",
  "title": "Evening Yoga",
  "description": "All level yoga session",
  "capacity": 20,
  "price": 60,
  "start_time": "2025-11-22T18:00:00",
  "end_time": "2025-11-22T19:00:00"
}
```

---

### 2.4 `PUT /classes/{id}`  (Update capacity or schedule)

Used by the system to decrease capacity after booking or by the business owner to manage schedule.

```json
{
  "capacity": 14
}
```

or

```json
{
  "start_time": "2025-11-22T19:00:00",
  "end_time": "2025-11-22T20:00:00"
}
```

---

### 2.5 `GET /booking?classId=...`

Returns bookings for a given class.  
Used in the business dashboard.

```http
GET /booking?classId=1
```

---

### 2.6 `POST /booking`  (Create booking)

Called when a customer confirms a booking.

```json
{
  "userId": "1",
  "classId": "1",
  "status": "confirmed",
  "createdAt": "2025-11-01T10:00:00"
}
```

---

### 2.7 `PUT /booking/{id}`  (Confirm / cancel from business portal)

Update booking status.

```json
{
  "status": "confirmed"
}
```

or

```json
{
  "status": "cancelled"
}
```

---

## 3. Error Handling & Notes

- Since MockAPI is used, error handling is kept simple:
  - Empty lists indicate "not found".
  - Network errors are wrapped into a `Failure` object on the Flutter side.
- Authentication is simplified:
  - No JWT or real sessions.
  - Password check is done in the Flutter app after fetching user by email.
