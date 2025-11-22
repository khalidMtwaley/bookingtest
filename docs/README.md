# Booking System Prototype – Submission

This project is a **two‑sided booking system** prototype built with **Flutter** and **MockAPI** as a mock backend.

It demonstrates:

- A **customer‑facing app** (search businesses, view classes, book sessions, map view).
- The start of a **business portal** (dashboard for bookings with confirm/cancel logic).
- A clean, layered architecture using **Cubit (Bloc)**, repositories, and Dio for networking.

> Note: The business portal is partially implemented (dashboard and booking status updates wired logically, but no full UI for adding/updating classes yet). The customer app is fully functional and represents the core flow of the challenge.

---

## 1. Tech Stack

- **Frontend**: Flutter 3.x
- **State Management**: flutter_bloc / Cubit
- **HTTP Client**: Dio
- **Mock Backend**: MockAPI.io (free tier)
- **Maps**: google_maps_flutter + Google Maps API key

---

## 2. Project Structure (High‑Level)

```text
lib/
  core/
    network/
      dio_consumer.dart
      api_consumer.dart
      end_points.dart
    enum/
      cubit_state/
  features/
    auth/
      data/
        models/
        repo/
      presentation/
        cubit/
        screens/
    business/
      data/
        repo/
      presentation/
        cubit/
        screens/
    classes/
      data/
        models/
        repo/
      presentation/
        cubit/
        screens/
    booking/
      data/
        models/
        repo/
      presentation/
        cubit/
        screens/
    map/
      presentation/
        google_map_businesses_screen.dart
```

- **Presentation layer**: Screens + Cubits.
- **Domain layer**: Repositories (AuthRepo, BusinessRepo, ClassesRepo, BookingRepo).
- **Data layer**: API calls via Dio + MockAPI.

---

## 3. How to Run (Flutter App)

1. Install Flutter and Dart on your machine.
2. Clone the repository:

   ```bash
   git clone <YOUR_REPO_URL>
   cd <YOUR_PROJECT_FOLDER>
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure **Google Maps API key**:

   - In `android/app/src/main/AndroidManifest.xml` add:

     ```xml
     <meta-data android:name="com.google.android.geo.API_KEY"
        android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
     ```

   - (Optional) For iOS, configure the API key in `AppDelegate`.

5. Make sure the endpoints in `EndPoints` match your MockAPI projects:

   - Users & Businesses base URL
   - Classes & Bookings base URL

6. Run the app:

   ```bash
   flutter run
   ```

---

## 4. Test Accounts

The following seed data exists in the **users** MockAPI resource:

- **Customer user**
  - Email: `khalid@test.com`
  - Password: `12345678`
  - Role: `customer`

- **Business user**
  - Email: `business@test.com`
  - Password: `12345678`
  - Role: `business`

---

## 5. Notes About Scope

- The **customer app** covers the full flow required by the challenge:
  - Login → Businesses → Classes → Class details → Booking with credits & capacity checks → Map view.

- The **business portal** is partially implemented:
  - Business dashboard screen with booking list + confirm/cancel logic is set up at Cubit/Repo level.
  - UI for creating and editing classes can be added on top of the existing structure.

See the other documentation files for more detail:

- `ARCHITECTURE.md`
- `ERD.md`
- `API_DOCS.md`
- `BUSINESS_WORKFLOW.md`
