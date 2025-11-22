# Business & Customer Workflow Explanation

This document explains how the booking system behaves from both sides:
- Customer side (mobile app)
- Business side (portal/dashboard – partially implemented)

---

## 1. Customer Journey

### 1.1 Login / Signup

1. Customer opens the app and lands on the login screen.
2. They can either:
   - Login using existing credentials, or
   - Sign up as a new customer (stored in `/users` with `role = "customer"`).
3. After a successful login, the app navigates to the **Customer Home** screen.

---

### 1.2 Browsing Businesses

1. The customer sees a list of available businesses (fitness centers, studios, etc.).
2. Data is loaded from `GET /businesses` via `BusinessCubit` and `BusinessRepo`.
3. The customer can either:
   - Tap on a business to see its classes, or
   - Open the **map view** to see businesses as pins on Google Maps.

---

### 1.3 Map View

1. Customer opens the map screen.
2. The app uses the same `BusinessRepo` data to create `Marker`s for each business using `lat` and `lng`.
3. Tapping a marker opens a bottom info window with business name/address.
4. Tapping the info window navigates to the **Business Classes** screen.

---

### 1.4 Viewing Classes for a Business

1. In `BusinessClassesScreen`, the app calls:  
   `GET /classes?businessId={id}`
2. Classes are displayed in a list with:
   - Title
   - Description
   - Price in credits
   - Capacity (remaining seats)
3. The customer taps on a class to see more details.

---

### 1.5 Class Details & Booking

1. `ClassDetailsScreen` shows:
   - Full description
   - Price
   - Capacity
   - Start/end time
2. When the customer taps **"Book Now"**:
   - The app navigates to `BookingScreen`.
   - `BookingScreen` displays:
     - Class info
     - Current user credits (from local storage or user model)

3. When the customer confirms:

   - The app validates:
     - `userCredits >= class.price`
     - `class.capacity > 0`
   - If not valid:
     - Shows an error (e.g., "Not enough credits", "Class is full").

4. If validation passes, the app performs three operations via `BookingRepo`:

   1. **Create booking**
      - `POST /booking`
      - Body includes:
        - `userId`
        - `classId`
        - `status = "confirmed"`
        - `createdAt` timestamp

   2. **Update user credits**
      - `PUT /users/{userId}`
      - Decrease `credits` by `class.price`.

   3. **Update class capacity**
      - `PUT /classes/{classId}`
      - Decrease `capacity` by `1`.

5. On success, the UI shows a confirmation message and can navigate back to the class list or home.

---

## 2. Business Owner Journey (Current Scope)

> Note: The business portal is partially implemented at submission time. The logic for confirming/cancelling bookings and loading business bookings is in place, but the UI for creating/updating classes is not fully implemented.

### 2.1 Business Login

1. A business owner logs in via the same login screen as customers.
2. In the `/users` resource, owners have `role = "business"`.
3. After login, the app checks the role:
   - If `role == "business"` → navigates to **BusinessDashboard**.

---

### 2.2 Viewing Bookings (Conceptual Flow)

1. The dashboard loads classes for the current business:
   - `GET /classes?businessId={businessId}`
2. For each class, it loads bookings:
   - `GET /booking?classId={id}`
3. The result is a flattened list of bookings for all business classes.

> In code, this is encapsulated in a `DashboardRepo` which is used by `DashboardCubit`.

4. The UI shows booking items:
   - Class ID (or title in a future enhancement)
   - Booking date
   - Current status

---

### 2.3 Confirming or Cancelling a Booking

From the business dashboard:

1. The owner taps "Confirm" on a booking:
   - App calls `PUT /booking/{id}` with `{ "status": "confirmed" }`.
2. The owner taps "Cancel":
   - App calls `PUT /booking/{id}` with `{ "status": "cancelled" }`.

The list then refreshes to show updated statuses.

---

## 3. Future Improvements (If More Time Were Available)

If more time is given, the following improvements would complete and polish the business portal:

1. **Full Class Management UI**
   - Screen for adding classes (`POST /classes`).
   - Screen for editing class details (`PUT /classes/{id}`).

2. **Better Booking Overview**
   - Group bookings by day (daily/weekly tabs).
   - Show class titles instead of IDs using a join in memory.

3. **Notifications / Activity Log**
   - A simple screen showing the latest bookings (order by `createdAt` descending).

4. **Profile & Settings**
   - Separate profile screen for customers and business owners.
   - Ability to update basic info.

5. **Stronger Validation & Error Handling**
   - Handle race conditions on capacity/credits in a real backend.
   - Proper authentication (JWT) if not using MockAPI.

Even without these enhancements, the current implementation shows the full customer journey and the core logic for a business to view and manage bookings.
