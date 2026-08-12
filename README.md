# Favorite Images

Favorite Images is a small Flutter gallery for capturing a photo or selecting an existing image from the device. Chosen files appear in a responsive grid and open in an interactive full-screen viewer.

## Features

- Camera and system photo-library source options through `image_picker`
- Responsive thumbnail grid
- Full-screen image viewing with pan and 0.8x to 5x zoom
- Graceful cancellation and file-load error states
- Android lost-data recovery when the picker activity is interrupted
- iOS camera and photo-library permission descriptions

Selected images are held in memory for the current application session. The app does not save a gallery index, copy files into permanent storage, upload images, or provide deletion/favorite toggles. Camera files returned by `image_picker` may reside in temporary cache.

## Tech Stack

- Flutter and Dart 3.12+
- Material 3
- `image_picker` for camera and gallery access
- `InteractiveViewer` for image pan and zoom

## Project Structure

```text
favimages/
|-- lib/main.dart        App, picker flow, grid, and image viewer
|-- test/widget_test.dart
|                         Empty-state and source-sheet tests
|-- android/             Android host configuration
`-- ios/                 iOS host and privacy descriptions
```

## Getting Started

### Prerequisites

- A Flutter SDK that includes Dart 3.12.2 or newer
- An Android or iOS development target
- A physical device for representative camera testing

The implementation renders selected files through `dart:io` and is intended for Android and iOS rather than Flutter web.

### Run

From the repository root:

```sh
cd favimages
flutter pub get
flutter run
```

List targets with `flutter devices` and use `flutter run -d <DEVICE_ID>` when more than one is connected. On iOS, choose a Development Team and a unique bundle identifier in Xcode before installing on a physical phone.

No API key or environment file is required. Accept camera or photo-library access when the operating system requests it.

## Usage

1. Select the add-image button in the app bar.
2. Choose **Take a photo** or **Choose from gallery**.
3. Complete the system picker; cancellation leaves the gallery unchanged.
4. Tap a thumbnail to open it against a black background.
5. Pinch or drag in the viewer to zoom and pan.

## Quality Checks

```sh
cd favimages
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```
