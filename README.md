## Getting Started

### Prerequisites

Ensure you have the following dependencies:

1. [Flutter SDK](https://flutter.dev/docs/get-started/install)
2. [Dart SDK](https://dart.dev/get-dart)

Flutter version used is: v3.29.0

### Installation Steps

1. **Get Dependencies**

   Run the following command in the project directory:

    ```bash
    flutter pub get
    ```

2. **Generate Assets**
   If the assets are not generated automatically (check Flutter Intl Plugins of your IDE), run:

    ```bash
      flutter pub run build_runner build --delete-conflicting-outputs
    ```

3. **Generate Freezed**
    If the freezed are not generated automatically (check Flutter Intl Plugins of your IDE), run:

    ```bash
        flutter pub run build_runner build
    ```

## Building and Running

To build and run the application, use:

    ```bash
        flutter run
    ```

## Linting

Ensure your code adheres to the project's linting rules by running:

```bash
Code kopieren
flutter analyze
```

