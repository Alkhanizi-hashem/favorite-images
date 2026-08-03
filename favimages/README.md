# Favorite Images

A Flutter personal gallery for taking photos or selecting images from the
device library. Selected images are displayed in a responsive grid and can be
opened in a full-screen, pinch-to-zoom viewer.

## Features

- Take a photo with the device camera
- Choose an image from the system photo library
- Display selected images in a responsive grid
- Open an image in a full-screen viewer
- Pan and zoom from 0.8x to 5x
- Handle cancelled selections without errors
- Recover picker results if Android destroys the activity under memory pressure

Images are retained for the current app session. Camera captures returned by
`image_picker` may be stored in temporary application cache and are not intended
as permanent storage.

## Requirements

- Flutter 3.44 or newer
- Android SDK 24 or newer for Android
- Xcode and iOS 13 or newer for iOS
- A physical device is recommended for camera testing

## Install Dependencies

```bash
flutter pub get
```

## Run on Android

Install Android Studio and use its SDK Manager to install an Android SDK,
build-tools, command-line tools, and an emulator system image. Then run:

```bash
flutter config --android-sdk "$HOME/Android/Sdk"
flutter doctor --android-licenses
flutter doctor
flutter devices
flutter run -d <android-device-id>
```

For a physical device, enable Developer Options and USB debugging before
connecting it. The `image_picker` Android implementation uses system intents
and the Android photo picker, so no broad camera or storage permissions are
needed in `AndroidManifest.xml`.

Build a debug APK with:

```bash
flutter build apk --debug
```

The output is `build/app/outputs/flutter-apk/app-debug.apk`.

## Run on iOS

iOS builds require macOS and Xcode:

```bash
open -a Simulator
flutter devices
flutter run -d <ios-device-id>
```

For a physical iPhone, select a development team and unique bundle identifier
for the Runner target in Xcode. Camera and photo-library privacy descriptions
are configured in `ios/Runner/Info.plist`.

## Quality Checks

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```
