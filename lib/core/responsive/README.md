# Responsive

Responsive design utilities for adaptive layouts across different screen sizes.

## 📁 Files

```
responsive/
├── app_breakpoints.dart    # Screen size breakpoints
└── responsive_utils.dart   # Responsive helper utilities
```

---

## 📐 Breakpoints

Predefined breakpoints for responsive design.

```dart
abstract class AppBreakpoints {
  // Width breakpoints
  static const double mobile = 0;      // 0-599
  static const double tablet = 600;    // 600-1023
  static const double desktop = 1024;  // 1024-1439
  static const double large = 1440;    // 1440+

  // Device-specific
  static const double smallPhone = 320;
  static const double phone = 375;
  static const double largePhone = 414;
  static const double smallTablet = 600;
  static const double tablet = 768;
  static const double largeTablet = 1024;
}
```

---

## 🎯 Responsive Framework Setup

Configured in `App` widget:

```dart
MaterialApp.router(
  builder: (context, child) => ResponsiveBreakpoints.builder(
    child: child!,
    breakpoints: [
      const Breakpoint(start: 0, end: 450, name: MOBILE),
      const Breakpoint(start: 451, end: 800, name: TABLET),
      const Breakpoint(start: 801, end: 1920, name: DESKTOP),
      const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
    ],
  ),
);
```

---

## 🛠️ Responsive Utils

Utility methods for responsive layouts.

### Screen Type Detection

```dart
import 'package:alter_template_flutter/core/core.dart';

// Check current screen type
if (ResponsiveUtils.isMobile(context)) {
  return MobileLayout();
}

if (ResponsiveUtils.isTablet(context)) {
  return TabletLayout();
}

if (ResponsiveUtils.isDesktop(context)) {
  return DesktopLayout();
}
```

### Responsive Values

```dart
// Get value based on screen size
final padding = ResponsiveUtils.value<double>(
  context,
  mobile: 16,
  tablet: 24,
  desktop: 32,
);

// With default fallback
final columns = ResponsiveUtils.value<int>(
  context,
  mobile: 2,
  tablet: 3,
  desktop: 4,
  defaultValue: 2,
);
```

### Screen Dimensions

```dart
final width = ResponsiveUtils.screenWidth(context);
final height = ResponsiveUtils.screenHeight(context);

// Percentage of screen
final halfWidth = ResponsiveUtils.widthPercent(context, 50);
final quarterHeight = ResponsiveUtils.heightPercent(context, 25);
```

### Safe Area

```dart
final topSafe = ResponsiveUtils.topSafeArea(context);
final bottomSafe = ResponsiveUtils.bottomSafeArea(context);
```

---

## 📱 Responsive Widgets

### ResponsiveBuilder

```dart
ResponsiveUtils.builder(
  context,
  mobile: (context) => MobileHomePage(),
  tablet: (context) => TabletHomePage(),
  desktop: (context) => DesktopHomePage(),
);
```

### ResponsiveGrid

```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: ResponsiveUtils.value(
      context,
      mobile: 2,
      tablet: 3,
      desktop: 4,
    ),
    childAspectRatio: ResponsiveUtils.value(
      context,
      mobile: 1.0,
      tablet: 1.2,
      desktop: 1.5,
    ),
  ),
  itemBuilder: (context, index) => ProductCard(products[index]),
);
```

### Conditional Widgets

```dart
Row(
  children: [
    // Always show
    const Logo(),
    
    // Only on tablet and larger
    if (ResponsiveUtils.isTabletOrLarger(context))
      const NavigationMenu(),
    
    const Spacer(),
    
    // Only on desktop
    if (ResponsiveUtils.isDesktop(context))
      const SearchBar(),
    
    // Show icon on mobile, full button on larger
    ResponsiveUtils.isMobile(context)
        ? IconButton(icon: Icon(Icons.search), onPressed: search)
        : ElevatedButton.icon(
            icon: Icon(Icons.search),
            label: Text('Search'),
            onPressed: search,
          ),
  ],
);
```

---

## 🎨 Responsive Typography

```dart
Text(
  'Welcome',
  style: ResponsiveUtils.value(
    context,
    mobile: Theme.of(context).textTheme.headlineSmall,
    tablet: Theme.of(context).textTheme.headlineMedium,
    desktop: Theme.of(context).textTheme.headlineLarge,
  ),
);
```

---

## 📏 Responsive Spacing

```dart
// Consistent spacing across devices
class AppSpacing {
  static double xs(BuildContext context) =>
      ResponsiveUtils.value(context, mobile: 4, tablet: 6, desktop: 8);
  
  static double sm(BuildContext context) =>
      ResponsiveUtils.value(context, mobile: 8, tablet: 12, desktop: 16);
  
  static double md(BuildContext context) =>
      ResponsiveUtils.value(context, mobile: 16, tablet: 24, desktop: 32);
  
  static double lg(BuildContext context) =>
      ResponsiveUtils.value(context, mobile: 24, tablet: 32, desktop: 48);
  
  static double xl(BuildContext context) =>
      ResponsiveUtils.value(context, mobile: 32, tablet: 48, desktop: 64);
}

// Usage
Padding(
  padding: EdgeInsets.all(AppSpacing.md(context)),
  child: MyWidget(),
);
```

---

## 🖼️ Responsive Images

```dart
Image.network(
  ResponsiveUtils.value(
    context,
    mobile: 'image_small.jpg',
    tablet: 'image_medium.jpg',
    desktop: 'image_large.jpg',
  ),
  width: ResponsiveUtils.widthPercent(context, 80),
);
```

---

## 📐 Adaptive Layouts

### Two-Column Layout

```dart
class AdaptiveLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (ResponsiveUtils.isMobile(context)) {
      // Stack vertically on mobile
      return Column(
        children: [
          DetailPanel(),
          ContentPanel(),
        ],
      );
    }

    // Side by side on larger screens
    return Row(
      children: [
        SizedBox(
          width: ResponsiveUtils.isDesktop(context) ? 400 : 300,
          child: DetailPanel(),
        ),
        Expanded(child: ContentPanel()),
      ],
    );
  }
}
```

### Master-Detail Pattern

```dart
class MasterDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = ResponsiveUtils.isTabletOrLarger(context);

    if (isWide) {
      return Row(
        children: [
          SizedBox(width: 300, child: MasterList()),
          VerticalDivider(),
          Expanded(child: DetailView()),
        ],
      );
    }

    return MasterList(
      onItemTap: (item) => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailView(item: item)),
      ),
    );
  }
}
```

---

## 📝 Best Practices

1. **Mobile-first** - Design for mobile, then scale up
2. **Use breakpoints consistently** - Stick to defined breakpoints
3. **Test on devices** - Emulators don't show everything
4. **Consider touch targets** - Larger on touch devices
5. **Adaptive, not just responsive** - Change layouts, not just sizes
6. **Performance** - Avoid expensive rebuilds on resize
