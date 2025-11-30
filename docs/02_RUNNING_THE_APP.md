# ▶️ Running the App

Get the app running and explore what's already built.

---

## Step 1: Install Dependencies

```bash
flutter pub get
```

---

## Step 2: Generate Code

Some files are auto-generated. Run this:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates:
- `*.g.dart` - Riverpod providers, JSON serialization
- `*.freezed.dart` - Immutable model classes

---

## Step 3: Run the App

```bash
flutter run
```

Or in VS Code: Press `F5`

---

## Step 4: Explore the App

The app has these screens ready:

| Screen | Route | What it does |
|--------|-------|--------------|
| Splash | `/` | Initial loading, checks auth |
| Login | `/login` | User login form |
| Register | `/register` | New user signup |
| Forgot Password | `/forgot-password` | Password reset |
| Home | `/home` | Main dashboard |
| Profile | `/profile` | User profile |
| Settings | `/settings` | App settings, theme toggle |
| Dev Tools | `/dev` | Developer utilities |

### Try These:

1. **Toggle Theme**: Go to Settings → Change theme
2. **See Toast**: Go to Dev Tools → Overlay Demos
3. **Check Routes**: Go to Dev Tools → Routes Reference

---

## Common Commands

| Command | What it does |
|---------|--------------|
| `flutter pub get` | Install packages |
| `flutter pub run build_runner build` | Generate code |
| `flutter pub run build_runner watch` | Auto-generate on file change |
| `flutter analyze` | Check for errors |
| `flutter test` | Run tests |
| `flutter clean` | Clear build cache |

---

## Troubleshooting

### "Can't find generated files"

Run the build runner:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### "Dependency errors"

Clean and reinstall:
```bash
flutter clean
flutter pub get
```

### "Analysis errors"

Check what's wrong:
```bash
flutter analyze
```

---

## Project Status

After setup, you should see:

```bash
$ flutter analyze
No issues found!

$ flutter test
All tests passed!
```

---

**Next:** [03_ADDING_A_PAGE.md](./03_ADDING_A_PAGE.md) →
