# Infovia

A modern, responsive Flutter application providing clear, accessible guidance for essential public information services—built with **Flutter & Dart only** and zero external runtime bloat.

## Features

- **Animated Splash Screen** — Branded Infovia logo, tagline, smooth loading bar, and fade transition.
- **Secure Authentication** — Functional Login, Registration, and Forgot Password screens with strong form validation and salted iterative password hashing.
  - **Demo Account:** `demo@infovia.app` / `Infovia@123`
- **Responsive Home Dashboard** — Personalized welcome banner, deep live search (across titles, eligibility, qualifications, documents, steps, and real-world examples), quick navigation chips, and adaptive `NavigationBar` (mobile) / `NavigationRail` (tablet & desktop).
- **Four Detailed Public Service Modules** — Dedicated pages with eligibility, benefits, basic qualification, interactive document checklists, and numbered step-by-step application procedures:
  1. **Identity Document**
  2. **Residence Certificate**
  3. **Student Service**
  4. **Health Scheme**
- **Interactive Document Checklist** — Unified checklist across all four categories with overall progress tracking, percentage badge, category filters, and reset support.
- **Categorized Quizzes** — Interactive multiple-choice quizzes across all four categories with live automatic score calculation, instant answer checking, explanations, full answer review, and retry flow.
- **Reference & Persistent Bookmarking** — Important information, document summaries, expandable application procedures, real-world examples, and persistent local bookmarking (`BookmarkStore`).
- **Persistent Light & Dark Themes** — Material 3 light, dark, and system theme switching saved locally via `ThemeStore`.

## Project Structure

```text
lib/
├── core/
│   ├── constants/        # App metadata & constants
│   ├── theme/            # Color tokens, typography, Material 3 themes, ThemeStore
│   ├── utils/            # Responsive breakpoint helpers
│   └── widgets/          # Reusable UI & animation components
├── features/
│   ├── auth/             # AuthUser, AuthService, validators, Login/Register/Reset
│   ├── checklist/        # Unified interactive Document Checklist screen
│   ├── home/             # Adaptive main shell, Home, Topics, Quiz, Settings
│   ├── reference/        # ReferenceScreen & persistent BookmarkStore
│   ├── services/         # ServiceItem model, catalog, and 4 detailed service pages
│   └── splash/           # Animated SplashScreen
├── app.dart              # Root InfoviaApp widget
└── main.dart             # Application entry point
```

## Getting Started

```bash
# Run tests
flutter test

# Analyze code
flutter analyze lib test

# Run the app
flutter run

# Build Android release APK
flutter build apk --release
```

## License

Built as a clean, modular Flutter & Dart showcase project.
