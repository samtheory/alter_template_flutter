# Theme

App theming with FlexColorScheme for comprehensive Material 3 design.

## 📁 Files

```
theme/
├── theme_provider.dart    # Theme state management
└── theme_provider.g.dart  # Generated Riverpod code
```

---

## 🎨 FlexColorScheme

Using FlexColorScheme for beautiful, consistent theming.

### Features

- 50+ built-in color schemes
- Full Material 3 support
- Automatic light/dark theme generation
- Surface blends for depth
- Typography customization

---

## 🌓 Theme Modes

Three theme modes available:

| Mode | Description |
|------|-------------|
| `ThemeMode.light` | Always light theme |
| `ThemeMode.dark` | Always dark theme |
| `ThemeMode.system` | Follow system setting |

---

## 🔧 Usage

### Access Theme Data

```dart
// In a ConsumerWidget
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final lightTheme = ref.watch(lightThemeProvider);
    final darkTheme = ref.watch(darkThemeProvider);

    return MaterialApp(
      themeMode: themeMode,
      theme: lightTheme,
      darkTheme: darkTheme,
    );
  }
}
```

### Change Theme Mode

```dart
// Set specific mode
ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);

// Toggle between light and dark
ref.read(themeModeProvider.notifier).toggle();
```

### Theme Mode UI

```dart
class ThemeSelector extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return SegmentedButton<ThemeMode>(
      segments: [
        ButtonSegment(
          value: ThemeMode.light,
          icon: Icon(Icons.light_mode),
          label: Text('Light'),
        ),
        ButtonSegment(
          value: ThemeMode.dark,
          icon: Icon(Icons.dark_mode),
          label: Text('Dark'),
        ),
        ButtonSegment(
          value: ThemeMode.system,
          icon: Icon(Icons.settings_suggest),
          label: Text('System'),
        ),
      ],
      selected: {themeMode},
      onSelectionChanged: (modes) {
        ref.read(themeModeProvider.notifier).setThemeMode(modes.first);
      },
    );
  }
}
```

---

## 🎯 Theme Configuration

### Current Theme Setup

```dart
@riverpod
ThemeData lightTheme(Ref ref) {
  return FlexThemeData.light(
    scheme: FlexScheme.blue,
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 7,
    subThemesData: const FlexSubThemesData(
      blendOnLevel: 10,
      blendOnColors: false,
      blendTextTheme: true,
      useM3Typography: true,
      useM2StyleDividerInM3: true,
      alignedDropdown: true,
      useInputDecoratorThemeInDialogs: true,
      fabUseShape: true,
      interactionEffects: true,
      bottomNavigationBarElevation: 0,
      bottomNavigationBarOpacity: 0.95,
      navigationBarOpacity: 0.95,
      navigationBarMutedUnselectedIcon: true,
      navigationRailOpacity: 0.95,
      navigationRailMutedUnselectedIcon: true,
      navigationRailLabelType: NavigationRailLabelType.all,
    ),
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
  );
}
```

### Changing Color Scheme

```dart
// Available schemes: FlexScheme.blue, FlexScheme.indigo,
// FlexScheme.hippieBlue, FlexScheme.aquaBlue, etc.

// Update theme_provider.dart
scheme: FlexScheme.indigo,  // Change this
```

### Custom Colors

```dart
@riverpod
ThemeData lightTheme(Ref ref) {
  return FlexThemeData.light(
    colors: const FlexSchemeColor(
      primary: Color(0xFF6750A4),
      primaryContainer: Color(0xFFEADDFF),
      secondary: Color(0xFF625B71),
      secondaryContainer: Color(0xFFE8DEF8),
      tertiary: Color(0xFF7D5260),
      tertiaryContainer: Color(0xFFFFD8E4),
      appBarColor: Color(0xFFEADDFF),
      error: Color(0xFFB3261E),
    ),
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 7,
  );
}
```

---

## 🎨 Accessing Theme Colors

```dart
// Using context
final primary = Theme.of(context).colorScheme.primary;
final surface = Theme.of(context).colorScheme.surface;
final error = Theme.of(context).colorScheme.error;

// Using context extensions
final primary = context.primaryColor;
final background = context.backgroundColor;

// All color scheme colors
Theme.of(context).colorScheme.primary
Theme.of(context).colorScheme.onPrimary
Theme.of(context).colorScheme.primaryContainer
Theme.of(context).colorScheme.onPrimaryContainer
Theme.of(context).colorScheme.secondary
Theme.of(context).colorScheme.surface
Theme.of(context).colorScheme.error
// ... and more
```

---

## 📝 Typography

### Access Text Styles

```dart
// Display
Theme.of(context).textTheme.displayLarge
Theme.of(context).textTheme.displayMedium
Theme.of(context).textTheme.displaySmall

// Headline
Theme.of(context).textTheme.headlineLarge
Theme.of(context).textTheme.headlineMedium
Theme.of(context).textTheme.headlineSmall

// Title
Theme.of(context).textTheme.titleLarge
Theme.of(context).textTheme.titleMedium
Theme.of(context).textTheme.titleSmall

// Body
Theme.of(context).textTheme.bodyLarge
Theme.of(context).textTheme.bodyMedium
Theme.of(context).textTheme.bodySmall

// Label
Theme.of(context).textTheme.labelLarge
Theme.of(context).textTheme.labelMedium
Theme.of(context).textTheme.labelSmall
```

### Custom Fonts

```dart
FlexThemeData.light(
  fontFamily: 'Roboto',
  // or use Google Fonts
  // fontFamily: GoogleFonts.poppins().fontFamily,
)
```

---

## 🔲 Component Theming

FlexColorScheme automatically themes all Material components:

### Buttons

```dart
ElevatedButton(...)   // Primary color, rounded
FilledButton(...)     // Primary color, filled
OutlinedButton(...)   // Primary border
TextButton(...)       // Primary text
```

### Input Fields

```dart
TextField(
  decoration: InputDecoration(
    labelText: 'Email',
    // Automatically styled with:
    // - Filled background
    // - Rounded corners
    // - Primary color focus
  ),
)
```

### Cards

```dart
Card(
  // Automatically has:
  // - Surface color with blend
  // - Rounded corners
  // - Subtle elevation
)
```

---

## 💾 Persisting Theme

Theme preference is automatically saved:

```dart
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    _loadSavedTheme();
    return ThemeMode.system;
  }

  Future<void> _loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('theme_mode');
    if (saved != null) {
      state = ThemeMode.values.firstWhere(
        (e) => e.name == saved,
        orElse: () => ThemeMode.system,
      );
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', mode.name);
  }
}
```

---

## 📝 Best Practices

1. **Use semantic colors** - `primary`, `error`, not hex codes
2. **Test both themes** - Always check light and dark modes
3. **Use ColorScheme** - Access colors via `colorScheme`, not theme
4. **Consistent spacing** - Use theme-based spacing
5. **Accessibility** - Ensure sufficient contrast ratios
6. **Surface blends** - Use for visual hierarchy
