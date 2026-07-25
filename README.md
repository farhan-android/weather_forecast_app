** Weather Forecast App**

This is my Task 02 submission for the App Development Internship at Devixo Solutions. The task was to build a Flutter app that pulls real-time weather data from a public API and shows it with a clean, modern interface — search a city, see the current conditions.

I wanted this one to feel less like a generic "card with some text on it" and more like an actual weather instrument panel. So the visual direction leans into that: the hero weather card changes gradient depending on the actual condition (clear, cloudy, rainy, snowy), and the humidity/wind/condition readout below it uses a monospace font, similar to how a digital weather station display would show numbers.

 **What it does**

- Search for any city and get the current weather
- Shows temperature, "feels like" temperature, humidity, wind speed, and condition
- Weather icon and background gradient both change based on the actual condition
- Proper loading state while the request is in flight
- Proper error handling — invalid city names get a clear message, not a crash
- Recent searches are saved locally and shown as tappable chips (bonus feature)
- Pull-to-refresh on the current city's weather
- Animated splash screen + custom app icon

 **API used**

I'm using **Open-Meteo** (open-meteo.com) instead of the more commonly used OpenWeatherMap. Main reason: it's completely free and doesn't require an API key at all, which made development a lot smoother — no waiting for key activation, no rate-limit worries for a student project.

The trade-off is that Open-Meteo needs coordinates, not a city name directly, so there are two API calls per search:
1. **Geocoding call** — turns the city name into latitude/longitude (and resolves it to the official city name)
2. **Weather call** — takes those coordinates and returns the current conditions

Open-Meteo also doesn't return icon images or plain-language condition text — just a numeric [WMO weather code](https://open-meteo.com/en/docs). I built a small mapper (`weather_code_mapper.dart`) that translates those codes into a description, a Material icon, and a gradient category.

 **Project structure**

```
lib/
  main.dart                       -> entry point, status bar styling
  models/
    weather_model.dart            -> weather data shape
    view_state.dart               -> idle / loading / success / error
  services/
    weather_service.dart          -> the two-step Open-Meteo API calls
    storage_service.dart          -> recent searches (shared_preferences)
  screens/
    splash_screen.dart
    home_screen.dart               -> state management + layout
  widgets/
    weather_search_bar.dart
    weather_hero_card.dart         -> the gradient "instrument panel" card
    weather_data_strip.dart        -> humidity / wind / condition readout
    idle_view.dart
    loading_view.dart
    error_view.dart
    recent_searches_list.dart
  utils/
    constants.dart                 -> API base URLs
    app_theme.dart                 -> colors, gradients, fonts
    weather_code_mapper.dart       -> WMO code -> description/icon/gradient
```

 **Setting it up**

1. Install Flutter if you haven't already: https://docs.flutter.dev/get-started/install
2. Open the project in Android Studio (or VS Code)
3. Get dependencies:
   ```
   flutter pub get
   ```
4. If the `android/` folder is missing (raw source only), run:
   ```
   flutter create .
   ```

No API key setup needed — Open-Meteo works out of the box.

 **Running it**

```
flutter run
```

For a more accurate feel of real performance (debug mode is noticeably slower to start):

```
flutter run --release
```

 **Building the APK**

```
flutter build apk --release
```

Output lands at:

```
build/app/outputs/flutter-apk/app-release.apk
```

 **A few implementation notes**

- State is handled with a simple `ViewState` enum (idle/loading/success/error) rather than a bunch of separate booleans — makes it impossible for the UI to end up in a contradictory state (like loading and error both true at once).
- The back button doesn't just close the app when a weather result is showing — it takes you back to the recent-searches view first (using `PopScope`), which felt like better behavior than losing your place immediately.
- This project only has the Android platform folder set up, since that's what the task asked for. Nothing about the actual Dart code is Android-specific — `flutter create .` would regenerate the other platforms if ever needed.

 **Submission checklist**

* Flutter source code
* APK file
* Screenshots
* Screen recording
* PDF report
* GitHub repository link