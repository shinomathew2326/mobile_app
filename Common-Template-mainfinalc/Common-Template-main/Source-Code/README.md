# Source-Code/

The Flutter application lives here. The project is named **EV Range Planner**.
All Flutter commands run from this directory.

The initial increment provides the animated launch and welcome flow, Material 3
themes, five-tab navigation, and a dashboard shell. Range and station values stay
unavailable until the user configures a vehicle or supplies verifiable data; the
app does not display fabricated results.

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter analyze
flutter test
flutter build apk --release
```

## Starting a new project here

If this folder is empty, scaffold the app in place:

```powershell
flutter create . --project-name <your_app> --org com.example --platforms=android,web
```
