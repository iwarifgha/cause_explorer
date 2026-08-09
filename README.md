# Cause Explorer

A Flutter application that demonstrates modern app architecture with Riverpod state management, reactive UI, and API consumption. Users can browse, search, filter, and save their favorite causes.

## Features

✨ **Cause List Screen**
- Fetch causes from a free public API (JSONPlaceholder)
- Display causes in beautiful cards with images, titles, and descriptions
- Real-time loading and error states

🔍 **Search & Filter**
- Search causes by title or description as you type
- Filter by category using interactive chips
- Toggle "Favorites only" view

❤️ **Favorite Management**
- Toggle favorite status on any cause card
- Favorites persist using SharedPreferences
- Favorite state syncs across list and detail screens

📱 **Detail Screen**
- View full cause information
- Toggle favorites from detail screen (instantly reflects on list)
- Beautiful card-based UI with expandable app bar

## Project Structure

Following clean architecture principles (inspired by the_raver_app pattern):

```
lib/
├── main.dart                          # App entry point with Riverpod ProviderScope
├── routes.dart                        # GoRouter navigation configuration
├── model/
│   └── cause.dart                     # Cause data model with API mapping
├── repositories/
│   └── cause_repository.dart          # Business logic layer (wraps services)
├── services/
│   ├── api/
│   │   └── cause_service.dart         # API communication (JSONPlaceholder)
│   └── local/
│       └── local_storage_service.dart # SharedPreferences for favorites
├── view_model/
│   └── causes_vm.dart                 # Riverpod providers & state management
├── view/
│   ├── screens/
│   │   ├── cause_list_screen.dart     # Main list screen
│   │   └── cause_detail_screen.dart   # Cause detail screen
│   └── widgets/
│       ├── cause_card.dart            # Reusable cause card widget
│       ├── search_bar.dart            # Search input widget
│       └── category_filter.dart       # Category filter chips
```

## Architecture Decisions

### Why Riverpod?
- **Declarative state management** - State is derived from providers, not imperative setters
- **Compile-time safety** - Provider graph validated at compile time
- **Fine-grained reactivity** - Only widgets watching specific providers rebuild
- **Testability** - Easy to mock and override providers in tests
- **No BuildContext required** - Can access state from anywhere

### Why Repository Pattern?
- **Separation of concerns** - UI doesn't know about API/storage details
- **Single responsibility** - CauseService handles API, LocalStorageService handles persistence
- **Testability** - Easy to mock repository for widget tests
- **Reusability** - Same repository can be used by multiple ViewModels

### Why GoRouter?
- **Type-safe routing** - Named routes with type-safe parameters
- **Deep linking support** - Built-in support for app links
- **Error handling** - Graceful error screens for invalid routes
- **Navigation middleware** - Can add guards, analytics, etc.

## Category Mapping Logic

The API doesn't provide categories, so we derive them from `userId`:

```dart
// Mapping logic in Cause.fromJson():
// userId 1, 6  → Health
// userId 2, 7  → Education
// userId 3, 8  → Emergency
// userId 4, 9  → Environment
// userId 5, 10 → Empowerment

// Implementation: ((userId - 1) % 5) maps to category index
```

This ensures consistent category assignment across sessions since userId is stable in the JSONPlaceholder API.

## How to Run

### Prerequisites
- Flutter 3.8.1 or later
- Dart 3.8.1 or later

### Setup & Run

```bash
# Clone or download the repository
cd cause_explorer

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Build for Release
```bash
# iOS
flutter build ios

# Android
flutter build apk
# or
flutter build appbundle
```

## Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_riverpod` | State management |
| `http` | HTTP client for API calls |
| `shared_preferences` | Local persistent storage (favorites) |
| `go_router` | Type-safe routing & navigation |
| `cached_network_image` | Image caching & placeholder handling |
| `google_fonts` | Beautiful typography |
| `equatable` | Value equality for models |

## API Details

**Base Endpoint:** `https://jsonplaceholder.typicode.com`

### Causes List
- **Endpoint:** `/posts`
- **Response:** Array of posts (we use first 100)
- **Mapping:**
  - Post `id` → Cause `id`
  - Post `title` → Cause `title`
  - Post `body` → Cause `description`
  - Post `userId` → Derived `category`

### Images
- **Source:** `https://picsum.photos/seed/{id}/400/300`
- **Cache:** Handled by `cached_network_image`

## State Management Flow

```
┌─────────────────────────────────────────────┐
│        CauseRepository                      │
│  (wraps services, orchestrates logic)       │
└──────────────┬──────────────────────────────┘
               │
       ┌───────┴────────┐
       │                │
┌──────▼──────┐  ┌──────▼──────────────────┐
│ CauseService│  │LocalStorageService     │
│ (API calls) │  │(Favorites persistence) │
└─────────────┘  └───────────────────────┘
       │                │
       └───────┬────────┘
               │
       ┌──────▼─────────────────┐
       │  Riverpod Providers    │
       │  causesProvider        │
       │  filteredCausesProvider│
       │  categoriesProvider    │
       └──────┬─────────────────┘
              │
       ┌──────▼─────────────────┐
       │   UI Screens & Widgets │
       │  (watch providers)     │
       └────────────────────────┘
```

## Key Features Implementation

### Search & Filter
- `searchQuery` & `selectedCategory` state in `CausesState`
- `getFilteredCauses()` method applies all filters
- `filteredCausesProvider` memoizes filtered results
- UI rebuilds only when filters change

### Favorites Sync
- Each Cause has `isFavorite` boolean
- Toggling updates SharedPreferences immediately
- Repository fetches all causes and hydrates from storage
- State updates propagate to all watching widgets

### Error Handling
- Try-catch in repository methods
- Error state displayed with retry button
- Graceful fallbacks for image loading

## Git Hygiene

The project follows clean commit practices:

```
Initial project setup with Flutter and Riverpod
├── docs: Add README with architecture guide
├── feat: Add Cause model with category derivation
├── feat: Add API service for fetching causes
├── feat: Add local storage service for favorites
├── feat: Add CauseRepository with business logic
├── feat: Add Riverpod state management providers
├── feat: Add CauseCard, SearchBar, CategoryFilter widgets
├── feat: Add CauseListScreen with search & filter
├── feat: Add CauseDetailScreen
├── feat: Add GoRouter navigation configuration
├── feat: Add main.dart with Material3 theme
└── chore: Update pubspec.yaml with dependencies
```

## Improvements with More Time

### UI/UX Enhancements
- [ ] **Pagination** - Load more causes as user scrolls (infinite scroll)
- [ ] **Animations** - Hero animations on card tap, page transitions
- [ ] **Dark mode** - Theme switching support
- [ ] **Offline mode** - Cache causes locally with Hive/Isar
- [ ] **Favorites management** - Dedicated favorites screen with reordering

### State Management
- [ ] **Advanced Riverpod** - Family providers for paginated lists, computed selectors
- [ ] **Error recovery** - Exponential backoff retry logic
- [ ] **Caching strategy** - ETags, cache invalidation
- [ ] **Analytics** - Track user interactions with providers

### Performance
- [ ] **Image optimization** - WebP format, responsive sizing
- [ ] **Lazy loading** - Load images only when visible
- [ ] **Filtering performance** - Use `compute()` for large datasets
- [ ] **Memory management** - Proper disposal of controllers

### Testing
- [ ] **Unit tests** - Repository, service logic
- [ ] **Widget tests** - Individual widgets with mocked providers
- [ ] **Integration tests** - Full user flows
- [ ] **API mocking** - Use `http.Client` mocks for testing

### Code Quality
- [ ] **Linting** - Enable strict Flutter/Dart rules
- [ ] **Code generation** - Freezed for immutable models, json_serializable
- [ ] **Documentation** - Inline docs for all public APIs
- [ ] **CI/CD** - GitHub Actions for tests, builds

## Development Notes

### Debugging Riverpod
```dart
// Enable Riverpod logger
final observer = ProviderObserver();
ProviderContainer(observers: [observer]);
```

### Testing Providers
```dart
test('fetch causes updates state', () async {
  final container = ProviderContainer();
  final causes = await container.read(causesProvider.notifier).fetchCauses();
  expect(causes, isNotEmpty);
});
```

## Troubleshooting

**Issue:** App shows "Failed to load causes"
- Check internet connection
- JSONPlaceholder API may be temporarily down (unlikely, it's very stable)
- Check Firebase rules if modified

**Issue:** Images not loading
- picsum.photos sometimes has slow responses
- Image caching should handle this gracefully
- Check network conditions

**Issue:** Favorites not persisting
- Ensure SharedPreferences initialized before using
- Check device storage permissions on Android

## License

This project is open source and available for educational purposes.

## Author

Built following clean architecture patterns and Flutter best practices.

---

**Last Updated:** August 2026
**Flutter Version:** 3.8.1+
**Dart Version:** 3.8.1+
