# Architecture Diagram & Explanation

This section describes the high‑level architecture of the booking system prototype.

---

## 1. Logical Architecture

```text
+------------------------------+
|        Flutter App           |
|  (Customer + Business UI)    |
+------------------------------+
              |
              v
+------------------------------+
|   Presentation Layer (UI)    |
|   - Screens                  |
|   - Widgets                  |
+------------------------------+
              |
              v
+------------------------------+
|   State Management Layer     |
|      (Cubit / Bloc)          |
|   - AuthCubit                |
|   - BusinessCubit            |
|   - ClassesCubit             |
|   - BookingCubit             |
+------------------------------+
              |
              v
+------------------------------+
|        Repository Layer      |
|   - AuthRepo                 |
|   - BusinessRepo             |
|   - ClassesRepo              |
|   - BookingRepo              |
+------------------------------+
              |
              v
+------------------------------+
|         Data Layer           |
|   - Dio (DioConsumer)        |
|   - EndPoints                |
|   - MockAPI REST endpoints   |
+------------------------------+
```

- **Presentation Layer**: Flutter screens/widgets responsible for rendering UI and capturing user interaction.
- **Cubit Layer**: Manages state transitions (loading/success/failure) and talks to repositories.
- **Repository Layer**: Contains the business logic for each domain (auth, businesses, classes, booking).
- **Data Layer**: Encapsulates HTTP requests via Dio to the MockAPI services.

---

## 2. Data Flow – Example: Customer Booking a Class

1. User logs in via `AuthScreen` → `AuthCubit.login()`.
2. `AuthCubit` calls `AuthRepo.login()`.
3. `AuthRepo` calls MockAPI `/users?email=...` via Dio.
4. `AuthRepo` verifies password, maps JSON → `UserModel` → returns it to `AuthCubit`.
5. `AuthCubit` emits `success` and navigates the app based on `user.role` (customer or business).

For booking flow:

1. Customer selects a business → `BusinessClassesScreen` loads classes with `ClassesCubit` using `ClassesRepo`.
2. Customer selects a specific class → `ClassDetailsScreen` → taps "Book Now".
3. `BookingScreen` triggers `BookingCubit.book()`.
4. `BookingRepo`:
   - Validates credits and class capacity.
   - POSTs a booking to `/booking`.
   - PUTs updated credits to `/users/{id}`.
   - PUTs updated capacity to `/classes/{id}`.
5. `BookingCubit` emits success and the UI shows a confirmation message.

---

## 3. Map Integration Architecture

- Screen: `GoogleMapBusinessesScreen`
- Uses `BusinessCubit` to load all businesses from `/businesses`.
- Converts each business to a `Marker` using its `lat` and `lng`.
- On marker tap, `InfoWindow.onTap` navigates to `BusinessClassesScreen(businessId: ...)`.

```text
BusinessCubit → BusinessRepo → GET /businesses → List<BusinessModel>
                   |
                   v
            GoogleMapBusinessesScreen
                   |
                   v
               Markers on map
```

---

## 4. Business Portal Architecture (Current Scope)

- Uses the same shared layers:
  - `AuthCubit` for login (role = `business`).
  - `DashboardCubit` (or a dedicated `BusinessCubit`) to load bookings.
  - `DashboardRepo` to:
    - Fetch classes for a business.
    - Fetch bookings per class.
    - Confirm/cancel bookings via PUT `/booking/{id}`.

The portal currently focuses on:

- Viewing bookings in a list
- Triggering confirm/cancel actions from the UI

The structure is intentionally kept similar to the customer flow to highlight reusability and separation of concerns.
