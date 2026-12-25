# Architecture

The application follows a type-organized flow:

```text
View -> ViewModel -> Repository -> Service
                    \-> Model
```

Screens and reusable UI are under `lib/view/`; state holders are under
`lib/view_model/`; repositories, external-source services, and immutable data
models live in their corresponding `lib/repositories/`, `lib/services/`, and
`lib/model/` directories.

## Dependency injection and state

`main()` awaits `setupLocator()` before `runApp`. GetIt registers infrastructure,
services, and repositories as lazy singletons, and view models as factories.
Preferences are initialized before registration. Views create their own
view-model providers; auth state is provided above `MaterialApp.router`.

The demo auth redirect is intentionally inactive because this app currently
has no authentication destination or login flow. The router refreshes when auth
state changes so a redirect policy can be added when that behavior is defined.

## Routing and networking

`router.dart` configures go_router and `MaterialApp.router`. The configured Dio
instance reads `API_BASE_URL` at build time (defaulting to the existing
JSONPlaceholder host), adds a secure-storage bearer token, and clears the
session on HTTP 401 responses. Services do not navigate.

`ApiResult<T>` represents successful and failed repository results.
`safeRequest` normalizes JSON object/list bodies, handles empty responses, and
converts Dio and response-parsing failures. Repositories also map local-storage
failures to `Failure`.

## Existing demo data and integrations

The displayed Kindred catalog remains the same seeded demo data and keeps
favorite changes in memory for the current app session. The separate
JSONPlaceholder `Cause` API flow remains available through its repository and
local favorites storage; it is not the source of the displayed demo catalog.
Support, history, profile, and notification content are demo repositories, not
live services.

The project has no Firebase or sqflite integration to initialize. Legacy
Riverpod and `http` dependencies are retained pending approval to remove
packages; the active app uses Provider and Dio.
