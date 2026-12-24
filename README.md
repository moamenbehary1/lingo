# Lingo

A clean, responsive Flutter learning app UI built with a feature-based architecture, custom theme extension, and bilingual localization (English & Arabic).

## Screenshots

| App Icon | Splash Screen | apk |
| :---: | :---: | :---: |
|<img width="101" height="121" alt="image" src="https://github.com/user-attachments/assets/e981d052-3c17-486f-976d-b9aab5570154" /> | <img width="336" height="761" alt="image" src="https://github.com/user-attachments/assets/9ba7fe27-498a-416e-9102-19c7c735d79f" /> | <img width="1081" height="93" alt="image" src="https://github.com/user-attachments/assets/1270392e-675c-4598-9d8f-bbd8b9bbb165" /> 


| Home | Profile | Settings |
| :---: | :---: | :---: |
|<img width="130" height="280" alt="image" src="https://github.com/user-attachments/assets/9a69d765-45f5-43ee-9ce7-991c8af991a1" />| <img width="130" height="280" alt="image" src="https://github.com/user-attachments/assets/0bbfe27a-2024-4d3f-9a16-ed6e3b61de12" /> | <img width="130" height="280" alt="image" src="https://github.com/user-attachments/assets/f3bea54e-15b8-4c67-a3b7-1b92fdf2d6c5" />
 

## Features

- **Home Screen**
  - Welcome banner card with an overall progress indicator.
  - Courses list powered by `CourseModel` and rendered with `ListView.separated`.
- **Profile Screen**
  - Circular avatar, user name, and role.
  - Summary stat cards (Courses, Lessons, Certificates).
  - Contact info cards (Email, Phone, Location) with LTR formatting for email and phone in Arabic mode.
  - Full-width **Edit Profile** action button.
- **Settings Screen**
  - Appearance section with a **Dark Mode** toggle switch (UI only).
  - General section with live **Language** switching (`English` / `العربية`), Notifications, and Log out tiles.
- **Bottom Navigation**
  - Custom lightweight `MainBottomNav` switching between Home, Profile, and Settings with `IndexedStack`.
- **Localization & Responsive UI**
  - Full English and Arabic (RTL) support via `easy_localization`.
  - Responsive sizing via `flutter_screenutil` (`designSize: 390 x 844`).
  - Custom `Cairo` typography across weights `300`–`800`.

## Project Structure

```text
lib/
├── main.dart
├── lingo_app.dart
├── core/
│   └── theme/
│       ├── app_color.dart
│       ├── app_text_style.dart
│       ├── app_theme.dart
│       └── light_colors.dart
└── features/
    ├── main/
    │   ├── main_screen.dart
    │   └── custom/
    │       └── main_bottom_nav.dart
    ├── home/
    │   ├── model/
    │   │   └── course_model.dart
    │   ├── preview/
    │   │   ├── home_screen.dart
    │   │   └── custom/
    │   │       └── home_body.dart
    │   └── widget/
    │       ├── course_card.dart
    │       └── welcome_card.dart
    ├── profile/
    │   ├── preview/
    │   │   ├── profile_screen.dart
    │   │   └── custom/
    │   │       └── profile_body.dart
    │   └── widget/
    │       ├── profile_info_card.dart
    │       └── stat_card.dart
    └── setting/
        ├── preview/
        │   ├── settings_screen.dart
        │   └── custom/
        │       └── settings_body.dart
        └── widget/
            └── setting_tile.dart
```

## Packages Used

| Package | Purpose |
| :--- | :--- |
| `easy_localization` | English & Arabic localization (LTR / RTL) |
| `flutter_screenutil` | Responsive UI scaling |
| `flutter_native_splash` | Native splash screen (`#006A60`) |
| `flutter_launcher_icons` | App launcher icons generation |
| `cupertino_icons` | iOS-style icons |

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repo-url>
   cd lingo
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Localization

Translation files live under `assets/translations/`:
- `assets/translations/en.json`
- `assets/translations/ar.json`

## Requirements

- Flutter SDK (Dart `^3.13.1`)
