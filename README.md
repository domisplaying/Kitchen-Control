# Kitchen Control

A cross-platform **Flutter** refrigerator inventory, household sharing, countdown timer, and recipe discovery application built with Dart and Material Design.

**Live Demo:** [https://kitchen-control-lqyr.onrender.com/](https://kitchen-control-lqyr.onrender.com/)

> **Flutter Web Demo Mode:** Updated to compile cleanly to **Flutter Web** (`web_demo/`) using Flutter 3 / Dart 3 with an embedded in-memory demo store (`AuthService` & `FirestoreService`) pre-seeded with a sample household, refrigerator categories (`Dairy & Eggs`, `Fresh Produce`, `Beverages`), items, and recipes so anyone can launch and test it immediately in a browser.

## Context

Originally built for the Temasek Polytechnic Year 2 **MBAP (Mobile App Development)** module to demonstrate cross-platform UI design, state streams, and cloud-backed inventory workflows.

## Technologies Used

| Layer | Technologies |
| --- | --- |
| **Framework & Language** | Flutter 3 (`MaterialApp`, `StreamBuilder`, named routes), Dart 3 |
| **Local State & Storage** | `shared_preferences` (theme persistence), `StreamController` broadcast stores |
| **Original Mobile Cloud Stack** | Firebase Authentication, Cloud Firestore, Firebase Storage, `flutter_local_notifications`, `image_picker` |
| **Deployment & Hosting** | Pre-built Flutter Web bundle (`web_demo/`) on Render Static Site via [`render.yaml`](render.yaml) |

## How It Works

### 1. Authentication & Theme Persistence (`lib/main.dart`, `lib/services/auth_service.dart`)
- Streams authentication state via `AuthService.getAuthUser()` between the landing screen (`MainScreen`), login/signup/password screens, and the main tabbed workspace (`LayoutScreen`).
- Persists user-selected Material swatch themes (`Orange`, `Purple`, `Pink`) using `SharedPreferences`.

### 2. Refrigerator Inventory & Household Sharing (`lib/screens/`, `lib/services/firestore_service.dart`)
- **My Kitchen (`home_screen.dart`, `category_list.dart`, `item_list.dart`):** Displays refrigerator categories and nested items with quantities and icons; supports adding, editing, and deleting categories and food items.
- **Household Management (`account_screen.dart`, `create_household_screen.dart`, `join_household_screen.dart`):** Allows creating or joining shared households by name and password to collaborate on fridge inventory.
- **Recipes & Timer (`search_screen.dart`, `recipe_screen.dart`, `set_timer_screen.dart`):** Browse ingredient lists for quick dishes and run an interactive cooking countdown timer.

## Demo Credentials

The web demo signs in automatically as the seeded demo account, or you can log out and test login/household flows with:
- **Email:** `demo@kitchencontrol.app`
- **Password:** `demo123`
- **Household:** `Frias Family Fridge` / `kitchen123`

## Deployment on Render

This project is configured for one-click static hosting on **Render** via [`render.yaml`](render.yaml):

- **Runtime:** `static` (`staticPublishPath: web_demo`, containing the compiled `flutter build web --release` bundle)

Want to deploy your own copy? Use Render's Blueprint deploy link:  
[Deploy to Render](https://render.com/deploy?repo=https://github.com/domisplaying/Kitchen-Control)

## Project Structure

```text
Kitchen-Control/
├── lib/
│   ├── main.dart              # App bootstrap, theme prefs & route table
│   ├── models/                # Category, Household & Recipes models
│   ├── screens/               # Login, Home, Items, Search, Recipes, Timer & Settings
│   ├── services/              # AuthService, FirestoreService & NotificationService
│   └── widgets/               # Reusable category/item lists & spacing widgets
├── web/                       # Flutter Web entrypoint & PWA icons
├── web_demo/                  # Compiled Flutter Web release bundle for static hosting
├── android/ & ios/            # Original native mobile targets
├── pubspec.yaml
└── render.yaml                # Render Static Site Blueprint configuration
```

## Running Locally

1. Clone the repository:
   ```bash
   git clone https://github.com/domisplaying/Kitchen-Control.git
   cd Kitchen-Control
   ```

2. Run with Flutter (Web or Android/iOS):
   ```bash
   flutter pub get
   flutter run -d chrome
   ```
   *(Or serve the pre-built `web_demo/` folder directly with any static HTTP server such as `npx serve web_demo`.)*
