# Around

A cross-platform Flutter mobile application for discovering, bookmarking, booking, and publishing local events across Morocco. Built with **Flutter**, **Riverpod**, **GoRouter**, **Supabase**, and **Google Maps**.


![wakatime](https://wakapi.dev/api/badge/elfennani/interval:any/project:around)

---

## Features

- **Discover & Filtering**
  - Auth-free browsing of published upcoming events
  - City selector (or all of Morocco) persisted locally
  - Debounced (`300ms`) title search
  - Extra filters sheet for **Category** and **Free events only**, with active filter badge count
  - Time range filter (*In 24 hours*, *In 7 days*, *In the next month*, *All Upcoming*)
  - Persistent **Card** vs. **Compact List** layout toggle (`SharedPreferences`)
  - Skeleton loading states (`Skeletonizer`)

- **Event Details & Interactions**
  - Scroll-responsive multi-image carousel with pagination indicators
  - Metadata pills, full description, and external website link (`url_launcher`)
  - Native sharing (`share_plus`)
  - Venue preview powered by Google Static Maps (tapping opens native Maps via `geo:` URI)

- **Ticketing & QR Passes (Simulated)**
  - Ticket quantity selector and payment method UI for paid events
  - Local booking persistence (`SharedPreferences`)
  - Scannable QR code passes (`qr_flutter`) accessible from Event Details and **My Tickets**

- **Authentication, Saved Events & Profile**
  - Email/password sign-in and sign-up backed by Supabase Auth + `profiles` table
  - Auth guards (`LoggedOutScreen`) on protected routes
  - Real-time cloud-synced bookmarks (`saved_events`)
  - Profile avatar upload with gallery picking, `1200×1200` PNG conversion, and cache eviction

- **Event Creation & Venue Proposals**
  - Multi-section validated form with character counters (`80` title / `500` description)
  - Upload up to 10 photos sequentially to Supabase Storage
  - Select an existing approved venue by city or propose a new venue with interactive coordinates via `map_location_picker`
  - Animated multi-stage upload and submission status screen (events and proposed venues start as `pending` for moderation)

- **Theming & Localization**
  - Adaptive **Light** and **Dark** themes following system settings
  - Bilingual support: **English (`en`)** and **French (`fr`)**

---

## Tech Stack

| Layer | Technology / Package |
| :--- | :--- |
| **Framework** | Flutter & Dart (`^3.13.5`) |
| **State Management** | `flutter_riverpod` (`^3.5.0`) — `Notifier`, `AsyncNotifier`, `FutureProvider`, `Mutation` |
| **Navigation** | `go_router` (`^18.2.0`) — `StatefulShellRoute.indexedStack` |
| **Backend (BaaS)** | `supabase_flutter` (`^2.0.0`) — Auth, PostgreSQL (with RLS), Storage |
| **Maps & Geolocation** | Google Maps Static API, `map_location_picker` (`^4.0.1`) |
| **Local Persistence** | `shared_preferences` (`^2.5.6`) |
| **Media & UI** | `cached_network_image`, `image_picker`, `platform_image_converter`, `skeletonizer`, `google_fonts`, `qr_flutter`, `flutter_debouncer` |
| **Localization** | `flutter_localizations`, `intl` (`l10n.yaml`) |

---

## Project Structure

```text
lib/
├── app/
│   ├── theme/          # Light & dark themes, color schemes, Google Fonts
│   ├── app.dart        # MaterialApp.router, l10n delegates, themeMode
│   └── router.dart     # GoRouter routes & bottom navigation shell
├── core/
│   ├── extensions/     # String capitalization & date display formatting
│   ├── utils/          # Static map URL builder & snackbar helper
│   └── widgets/        # EventCard, EventListItem, ListModeToggle, MainScaffold, etc.
├── features/
│   ├── auth/           # Login, SignUp, AuthRepository, mutations
│   ├── discover/       # DiscoverScreen, DiscoverViewModel, TimeFilter
│   ├── events/         # EventDetails, CreateEvent, VenueFormSection, EventRepository
│   ├── profile/        # ProfileScreen, avatar upload, logout mutation
│   ├── saved/          # SavedScreen, SavedRepository, bookmark mutation
│   └── tickets/        # GetTicketSheet, TicketPassDialog, TicketsScreen, TicketsNotifier
├── l10n/               # Generated English & French AppLocalizations
├── shared/             # Shared models (BasicEvent, City, Category, Venue) & prefsProvider
└── main.dart           # Env loading, Supabase & SharedPreferences initialization
```

---

## Getting Started

### 1. Prerequisites
- Flutter SDK (Dart `^3.13.5`)
- A **Supabase** project
- A **Google Cloud** API key with **Maps Static API** and **Maps SDK / Places** enabled

### 2. Environment Configuration
Create a `.env` file in the project root (use `.env.template` as template):

```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_PUBLISHABLE_KEY=your_supabase_anon_or_publishable_key
MAPS_API_KEY=your_google_maps_api_key
```

Also create a `android/local.properties` file in the project root (use `android/local.properties.template` as template):

```env
sdk.dir=
flutter.sdk=
flutter.buildMode=
flutter.versionName=
flutter.versionCode=
MAPS_API_KEY=
```

### 3. Supabase Setup
Ensure your Supabase project has:
- **PostgreSQL Tables (with RLS enabled):**
    - `profiles` (`id`, `fullname`, `avatar_url`, `role`, `created_at`)
    - `cities` (`id`, `name`, `country`, `latitude`, `longitude`, `created_at`)
    - `categories` (`id`, `name`, `slug`, `created_at`)
    - `venues` (`id`, `name`, `address`, `latitude`, `longitude`, `city_id`, `image_url`, `status`, `created_at`)
    - `events` (`id`, `title`, `description`, `category_id`, `venue_id`, `organizer_id`, `starts_at`, `price`, `website_url`, `status`, `created_at`)
    - `event_images` (`id`, `event_id`, `order`, `image_url`, `created_at`)
    - `saved_events` (`id`, `user_id`, `event_id`, `created_at`)
- **Storage Buckets:**
    - `avatars` (stores `{user_id}/avatar.png`)
    - `events` (stores `{user_id}/{uuid}.png`)

### 4. Install Dependencies & Run

```bash
flutter pub get
flutter gen-l10n
flutter run
```

---

## Notes & Known Limitations

- **Simulated Ticketing:** Ticket purchases are mocked and persisted locally under `mock_tickets` in `SharedPreferences` without a live payment gateway or server-side ticket verification.
- **Moderation Workflow:** Newly created events and proposed venues default to `status = 'pending'` and require approval in Supabase (`status = 'published'`) before appearing in the public Discover feed.
- **Venue Images:** Proposed venues default `image_url` to `null` and fall back to Google Static Maps previews.