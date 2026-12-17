# Cop-Cup: Event, Food Ordering & Payments App

[![CI](https://github.com/engr-furqan-dev/Cop-Cup/actions/workflows/ci.yml/badge.svg)](https://github.com/engr-furqan-dev/Cop-Cup/actions/workflows/ci.yml)
![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![Riverpod](https://img.shields.io/badge/state-Riverpod%20%2B%20Provider-blueviolet)
![i18n](https://img.shields.io/badge/i18n-EN%20%7C%20FR-informational)

A production-scale, multi-role Flutter app for events. Attendees discover events nearby, order food and drinks from sellers, pay, and collect orders with QR codes. Organisers (responsibles) and sellers run their own operations from dedicated dashboards.

> ~56k lines of Dart across 300+ files, organised feature-first.

## User roles

| Role | What they can do |
|---|---|
| **User** (attendee) | Discover nearby and popular events, search and filter, favourites, calendar, cart and checkout, order history, transactions, QR scanning, in-app chat |
| **Responsible** (organiser) | Create events and categories, onboard sellers, manage food categories and items, delivery charges, payment methods, bank accounts, money transfers and orders |
| **Seller** | Manage incoming orders and coupons, handle QR-based order pickup, contact support, manage settings |

## Highlights

- 🔐 **Authentication**: email/password, phone OTP, Google Sign-In and Sign in with Apple, plus separate professional sign-up flows
- 📍 **Location**: Google Maps, geolocation and geocoding for nearby events
- 🔔 **Push notifications**: Firebase Cloud Messaging and local notifications
- 💬 **In-app chat** with inbox and chat rooms
- 📊 **Analytics dashboards** built with `fl_chart`
- 🧾 **QR codes**: generating and scanning for orders and professional profiles
- 🌍 **Localisation**: English and French with ARB files (`flutter_localizations`)
- 📱 **Responsive layouts** with `responsive_framework` and `device_preview`
- ⚙️ **Functional error handling** with `fpdart`

## Tech stack

| Area | Technology |
|---|---|
| Framework | Flutter (Dart 3) |
| State management | Riverpod and Provider |
| Navigation | go_router with custom route transitions |
| Backend | REST API (`http`) and Firebase (Auth, Messaging) |
| Maps & location | google_maps_flutter, geolocator, geocoding |
| UI | Lottie, shimmer, flutter_spinkit, flutter_slidable, dotted_border |

## Architecture

```
lib/
├── l10n/                    # ARB translation files (en, fr)
└── src/
    ├── core/                # API client, endpoints, notification services
    ├── common/              # Shared widgets, constants, utils
    ├── models/              # Typed API models
    ├── routes/              # go_router setup, transitions, error route
    ├── theme/
    └── features/
        ├── get_started/     # Onboarding, language and theme selection
        ├── user/            # auth · home · search · events · cart · payment · chat · qr_scan · profile …
        ├── responsible/     # events · sellers · food menu · payments · orders …
        ├── seller/          # orders · coupons · qr · settings
        ├── professional_signup/
        └── user_management/
```

Each feature module follows a **pages / widgets / provider / controller / repository** split. UI code doesn't call the network directly: it goes through repositories that wrap the shared `ApiHelper`.

## Getting started

**Prerequisites:** Flutter SDK (Dart ≥ 3.5), a Firebase project, and a Google Maps API key.

```bash
git clone https://github.com/engr-furqan-dev/Cop-Cup.git
cd Cop-Cup
flutter pub get
flutterfire configure     # connect your Firebase project
flutter gen-l10n          # generate localisation classes
flutter run
```

## Testing

```bash
flutter test
```

Unit tests cover JSON parsing and serialisation of the core API models. CI runs analysis and tests on every push and pull request.

## Author

**Engr. Syed Furqan Haider**, Flutter developer. [GitHub](https://github.com/engr-furqan-dev)
