# Cause Explorer / Kindred

**Cause Explorer** is a polished Flutter mobile prototype for discovering charitable causes, learning about their impact, and preparing to contribute. It demonstrates a scalable, type-organized architecture and a complete user journey from onboarding through cause discovery, support flows, contribution history, notifications, and profile management.

The current release is intentionally frontend-first: cause catalogs and most account data are backed by demo repositories, while real service integration is prepared through Dio, secure storage, and repository boundaries. A production backend will be added in a later phase.

> **Portfolio project:** built to show practical Flutter engineering, maintainable application structure, responsive UI work, state management, local persistence, navigation, and an integration-ready architecture.

---

## Why This Project Matters

Cause Explorer solves a product problem that is common to consumer mobile applications: helping users move from discovery to action without making the experience confusing or fragile.

The application demonstrates the ability to:

- Build a complete mobile experience rather than isolated screens
- Separate presentation, state, data access, and domain models
- Make the UI ready for real API, authentication, and persistence services
- Handle loading, empty, error, and navigation states
- Create reusable widgets and consistent product theming
- Keep demo behavior clear and replaceable instead of obscuring it in the UI

This is a strong foundation for a real philanthropic or social-impact platform.

---

## Product Features

### Discovery

- Browse curated causes with cause cards and impact summaries
- Search causes by name or description
- Filter the catalog by category
- Explore individual cause details, location, funding progress, and remaining time
- Move into a dedicated support flow

### Navigation

- Onboarding splash experience
- Bottom-navigation shell for primary application areas
- Route-based navigation with GoRouter
- Dedicated routes for cause details and support
- Graceful handling for unknown and missing-detail routes

### Personalization and Account UI

- View contribution history
- Review notifications
- Manage profile information
- View and use favorite-oriented UI
- Prepare authentication state through a dedicated view model and secure token storage

### Resilience and Data States

- Centralized API result types for success and failure
- Dio request configuration and bearer-token headers
- Automatic secure-session clearing after HTTP 401 responses
- Local storage support for SharedPreferences-backed data
- Repository mappings that keep UI code independent of service details

---

## Current Demo Scope

Cause Explorer is a realistic frontend prototype, not yet a production backend application.

- The Kindred cause catalog is seeded demo data.
- Demo cause favorites are maintained for the current app session.
- Support, history, profile, notification, and notification-related repositories provide demo content.
- The legacy JSONPlaceholder cause flow is available as a separate API integration example.
- Authentication infrastructure exists, but the demo redirect is inactive until a real authentication destination is implemented.

These boundaries are intentional. They allow the app to demonstrate its complete experience today while making backend replacement straightforward.

---

## Planned Backend Integration

A real backend will be added as the next major product phase. The planned integration would provide:

- User registration and login
- Secure session management
- Server-authoritative cause catalogs
- User-specific favorites
- Contribution and payment status records
- Real-time or synchronized notifications
- Profile and account management
- Cause updates and organization information
- Server-side search, pagination, filtering, and analytics

The existing `Dio`, `GetIt`, `ApiResult`, repository, secure-storage, and `ViewModel` layers are designed to absorb those services without rewriting the presentation layer.

---

## Technology Stack

| Area | Technology |
|---|---|
| UI framework | Flutter / Dart |
| State management | Provider and ChangeNotifier |
| Dependency injection | GetIt |
| Navigation | GoRouter |
| Networking | Dio |
| Local preferences | SharedPreferences |
| Secure storage | flutter_secure_storage |
| API data demo | JSONPlaceholder |
| UI utilities | material_ui, Google Fonts, ScreenUtil |
| Testing | Flutter test |

The project also retains the earlier cause/API and Riverpod implementation where useful while the active application increasingly follows the Provider, GetIt, Dio, and repository architecture.

---

## Architecture

The project uses a type-organized, layered architecture:

```text
View
  |
  v
ViewModel
  |
  v
Repository
  |
  v
Service / Local Storage / Secure Storage
```

### Architectural responsibilities

- **View:** Widgets and screens responsible for rendering and user interaction
- **ViewModel:** ChangeNotifier classes that expose state and coordinate actions
- **Repository:** Feature-oriented data rules and service abstraction
- **Service:** Dio and platform-specific integrations
- **Model:** Typed domain objects and normalized API results

`main()` initializes preferences and application dependencies before the root app is created. GetIt registers infrastructure and repositories as lazy singletons and view models as factories.

For the full implementation design, see [ARCHITECTURE.md](ARCHITECTURE.md).

---

## Project Structure

```text
lib/
├── main.dart                 # Application entry point
├── locator.dart              # GetIt dependency registration
├── router.dart               # GoRouter application routes
├── model/                    # Cause, profile, result, and feature models
├── repositories/             # Feature data and demo repositories
├── services/                 # Dio API client and platform storage services
├── view/                     # Screens, shell, splash, and reusable UI
├── view/theme/               # Shared application theme
├── view/widgets/             # Reusable cause, search, and filter widgets
└── view_model/               # Provider/ChangeNotifier application state

test/
├── repositories/             # Repository behavior tests
├── services/                 # API client and service tests
├── view_model/               # Feature state tests
└── widget_test.dart          # End-to-end widget navigation test
```

---

## Engineering Highlights

### Integration-ready networking

A shared Dio instance is created through GetIt and supports:

- Build-time `API_BASE_URL` configuration
- Authorization bearer headers
- Secure-token lookup
- HTTP 401 session cleanup
- Centralized feature services

```dart
dart-define=API_BASE_URL=https://api.example.com
```

### Normalized API results

`ApiResult<T>` separates successful data from failures, allowing repositories and view models to handle API outcomes consistently instead of spreading raw exceptions across the UI.

### Replaceable demo repositories

Demo repositories provide typed, feature-level data today. Replacing a demo repository with a real implementation does not require changes to the feature's public repository contract or widget structure.

### Reusable cause UI

Cause cards, search fields, category filters, navigation shells, details, and support flows are composed from a consistent set of widgets and theme primitives.

### Test-oriented structure

Repository, service, view-model, and widget tests live alongside the implementation, making business behavior and navigation independently verifiable.

---

## Screens and User Journey

1. A branded splash screen introduces the product.
2. The user enters the bottom-navigation application shell.
3. They browse causes on the home screen or search and filter on Explore.
4. Selecting a cause opens a detail route with impact and funding information.
5. The support route presents the contribution experience.
6. History, notifications, and profile areas provide account-oriented context.

The main widget test verifies this navigation journey from onboarding through cause detail and support.

---

## Getting Started

### Prerequisites

- Flutter SDK compatible with the project environment
- Dart SDK 3.8.1 or later
- Android Studio or VS Code with Flutter tooling
- An Android emulator, iOS simulator, or connected device

### Installation

```bash
git clone <repository-url>
cd cause_explorer
flutter pub get
flutter run
```

### Run against a custom API base URL

The default development URL is JSONPlaceholder:

```bash
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

The value is read at build time by the Dio configuration in `lib/locator.dart`.

---

## Testing

Run all project tests:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

Build an Android debug APK:

```bash
flutter build apk --debug
```

---

## Backend-Ready Roadmap

The next implementation phase will focus on replacing demo boundaries with real systems:

- [ ] Add authentication screens and server session handling
- [ ] Replace seeded cause repositories with REST or GraphQL endpoints
- [ ] Add pagination and server-side search
- [ ] Persist favorites through a user account
- [ ] Connect contribution and payment flows
- [ ] Store notification and contribution history remotely
- [ ] Add organizations and cause administration
- [ ] Introduce offline caching and synchronization
- [ ] Add analytics and crash reporting
- [ ] Add CI/CD for tests and platform builds

---

## Future UX Improvements

- Dark mode
- Skeleton loading states
- Infinite scrolling and pull-to-refresh
- Animated route and card transitions
- Personal recommendations
- Multi-currency support
- Accessibility and localization pass
- Improved image loading and responsive layouts
- Enhanced empty and retry experiences

---

## Project Status

Cause Explorer is currently a functional frontend and architecture prototype. It demonstrates real Flutter patterns and a complete demonstrative user flow, while backend-authoritative features remain intentionally isolated behind future integrations.
