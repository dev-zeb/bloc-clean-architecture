# Products Clean Architecture Demo

A Flutter application that fetches products from the public
[DummyJSON Products API](https://dummyjson.com/products), caches them locally,
and displays them using BLoC with pagination and offline support.

This is an interview assignment and learning project, useful as a reference for
Flutter BLoC and layered architecture. The original requirements are in the
[assignment PDF](Flutter_%28senior%29_first_round_tasks.pdf).

---

## ✨ Features

- Paginated product list (limit = 10)
- Infinite scrolling
- Pull-to-refresh
- Hive-based local caching
- Offline-first behavior with cached data fallback
- Connectivity-aware UI (online/offline indicator + snackbar)
- Auto-sync every 2 minutes (skipped when offline)
- Manual sync via AppBar
- Non-destructive refresh (loaded pages remain visible)
- Handles API errors (empty, failure, unauthorized)
- `401 / 403` → redirects to mock login page

---

## 🧱 Architecture

This project follows **Clean Architecture**:

- core → shared utilities, network, error handling, DI
- domain → entities, repositories, use cases
- data → models, data sources, repository implementations
- presentation → BLoC, UI (screens + widgets)

### State Management

- `flutter_bloc` (BLoC pattern)

### Error Handling

- Functional programming using `Either` from `fpdart`

---

## ⚙️ Tech Stack

- Flutter 3.x
- BLoC (flutter_bloc)
- Hive (local storage)
- Dio (network layer)
- get_it (dependency injection)
- fpdart (functional error handling)
- integration_test + flutter_test (testing)

---

## 💾 Caching & Sync Behavior

- Products are cached locally using Hive
- Pull-to-refresh starts at page 1 and refreshes all loaded pages, preserving
  the visible list (an intentional extension of the original assignment)
- Manual sync / reconnect / auto-sync:
  - Refresh only already loaded pages
  - Do NOT collapse list back to page 1
- Auto-sync runs every 2 minutes (online only)
- Offline scrolling:
  - Loads next page from cache if available
  - Otherwise shows failure feedback
- Failed API requests fall back to the requested cached page when available.
  Unauthorized responses still redirect to the mock login page.

---

## 🔐 Unauthorized Flow

The `/products` endpoint is public.

To test `401 / 403` behavior:

1. Change endpoint in `AppConstants`:

```
/products to /auth/products
```

2. Run the app

3. App will redirect to **Mock Login Page**

---

## ▶️ Running the App

Validated with Flutter 3.38.3 / Dart 3.10.1. Use a compatible SDK with Dart 3.8
or newer for the locked dependencies.

```bash
flutter pub get
flutter run
```

## 🧪 Running Tests
Run unit and widget test:
```
flutter test
```

Run integration tests on a connected device:
```
flutter test integration_test -d <device_id>
```

You can list available devices using:
```
flutter devices
```

Run analysis and unit/widget tests together, optionally followed by integration
tests on a device:

```bash
./run.sh
./run.sh macos
FLUTTER_BIN=/path/to/flutter/bin/flutter ./run.sh
```

The runner preserves caches, CocoaPods lockfiles, and shared Xcode build data.

## 📌 Notes

- Hive is used without code generation for simplicity
- The mock login page is intentionally minimal (requirement-focused)
- Authentication, a backend, and production deployment are outside this demo's scope
- BLoC lifecycle/state logging and HTTP body logging run only in debug builds
- Cache freshness uses one timestamp for all pages; there is no per-page expiry
  or transactional snapshot across a multi-page sync
- An online check does not guarantee that the API is reachable; cached fallback
  is shown as cached data, while connectivity is reported separately
