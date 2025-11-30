# 🚀 Start Here - Flutter DDD Template

Welcome! This guide will help you understand the template step by step.

## 📍 You Are Here

```
Don't panic! This template looks complex, but it's actually just 3 simple layers:

┌─────────────────────────────────────────────────────────────┐
│                        YOUR APP                              │
├─────────────────────────────────────────────────────────────┤
│  PRESENTATION  │  What users see (pages, widgets, state)    │
├─────────────────────────────────────────────────────────────┤
│     DOMAIN     │  Business rules (what the app DOES)        │
├─────────────────────────────────────────────────────────────┤
│      DATA      │  Where data comes from (API, database)     │
└─────────────────────────────────────────────────────────────┘
```

---

## 🗺️ Roadmap - Where to Start

### Day 1: The Basics
1. **[01_PROJECT_STRUCTURE.md](./01_PROJECT_STRUCTURE.md)** - Understand the folder layout
2. **[02_RUNNING_THE_APP.md](./02_RUNNING_THE_APP.md)** - Run and explore the app
3. **[03_ADDING_A_PAGE.md](./03_ADDING_A_PAGE.md)** - Create your first page

### Day 2: Navigation & State
4. **[04_NAVIGATION.md](./04_NAVIGATION.md)** - How routing works
5. **[05_ADDING_AN_API.md](./05_ADDING_AN_API.md)** - Connect to backend API
6. **[06_STATE_MANAGEMENT.md](./06_STATE_MANAGEMENT.md)** - Riverpod patterns

### Day 3: Polish
7. **[07_BEST_PRACTICES.md](./07_BEST_PRACTICES.md)** - Tips and patterns

---

## 🎯 Quick Start (5 minutes)

### 1. Run the app
```bash
flutter pub get
flutter run
```

### 2. Explore these files first:
```
lib/
├── main.dart              ← App entry point
├── app/app.dart           ← App configuration
└── features/
    └── home/
        └── presentation/
            └── pages/
                └── home_page.dart  ← A simple page example
```

### 3. Make a change
Open `home_page.dart` and change some text. Hot reload. See it update!

---

## 🧠 The Mental Model

Think of it like a restaurant:

| Layer | Restaurant | Code |
|-------|------------|------|
| **Presentation** | Waiter (talks to customer) | Pages, Widgets |
| **Domain** | Chef (knows recipes) | Business Logic |
| **Data** | Kitchen supplies (ingredients) | API, Database |

The waiter doesn't cook. The chef doesn't serve. Each has one job.

---

## ❓ Common Questions

### "Where do I put my code?"

| I want to... | Put it in... |
|--------------|--------------|
| Create a new screen | `lib/features/[name]/presentation/pages/` |
| Add a button/widget | `lib/features/[name]/presentation/widgets/` |
| Call an API | `lib/features/[name]/data/datasources/` |
| Store data locally | `lib/core/database/` |
| Add a utility function | `lib/core/utils/` |
| Add a new route | `lib/router/routes.dart` |

### "What files can I ignore for now?"

These are auto-generated or advanced - skip them initially:
- `*.g.dart` files (generated code)
- `*.freezed.dart` files (generated code)
- `lib/core/config/injectable_config.dart` (dependency injection)
- `lib/core/network/interceptors/` (HTTP interceptors)

### "Is this overkill for my small app?"

Maybe! This template is designed for **medium to large** apps. For a simple app:
- You can skip the `domain` layer
- Put everything in `presentation` and `data`
- Still use the `core` utilities

---

## 📁 Simplified View

Forget the complexity. Here's what matters:

```
lib/
├── main.dart          # Start here
├── app/               # App setup
├── core/              # Shared utilities (use these!)
│   ├── services/      # Storage, permissions, toast
│   ├── theme/         # Colors, text styles
│   └── utils/         # Validators, helpers
├── features/          # Your app screens
│   ├── auth/          # Login, register
│   ├── home/          # Main screen
│   └── settings/      # Settings screen
└── router/            # Navigation
    └── routes.dart    # All your routes here
```

That's it. Everything else is just organization within these folders.

---

## 🆘 Need Help?

1. Check the README in each folder (they all have one!)
2. Look at existing features as examples
3. The `dev/` feature has demos of all core services

---

**Next Step:** Read [01_PROJECT_STRUCTURE.md](./01_PROJECT_STRUCTURE.md) →
