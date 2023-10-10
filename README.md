## 🚀 Antes de comenzar

- 📝 Recuerda que este es un proyecto Flutter. Es esencial actualizar los paquetes al inicio del proyecto y verificar la compatibilidad y funcionamiento en ambas plataformas.

## 📦 Paquetes principales

Antes de empezar, es recomendable familiarizarse con los siguientes paquetes:

- **Riverpod**: Gestión de estado e inyección de dependencia. [Más info](https://riverpod.dev/es/docs/getting_started)
- **Freezed**: Generador de código. [Más info](https://pub.dev/packages/freezed)
- **Dio**: Cliente HTTP. [Más info](https://pub.dev/packages/dio)
- **EasyLocalization**: Gestión de traducciones de la app. [Más info](https://pub.dev/packages/easy_localization)
- **GoRouter**: Gestión de navegación. [Más info](https://pub.dev/packages/go_router)

## 📂 Estructura del proyecto

- `src`
    - `core`
        - `base`: Clases base para vistas y gestores de estado.
        - `base_widget`: Widgets base del proyecto.
        - `extensions`: Extensiones útiles.
        - `managers`: Gestores core como EnvironmentManager, LoginStateProvider y PreferencesManager.
        - `navigation`: Definición de navegación de la app.
        - `networking`: Gestión de llamadas al API.
        - `styles`: Relativo al sistema UI.
    - `flows`: Flujos de la aplicación.
        - `providers`
        - `states`
        - `ui`
    - `models`: Clases del proyecto.
    - `widgets`: Widgets utilizados en todo el proyecto.

## 🔧 Comandos útiles

- `flutter packages pub run build_runner build --delete-conflicting-outputs`: Inicia la generación de código.
- `flutter run --release`: Ejecuta la app en modo release.
- `pod install`: (Debes estar en la carpeta iOS del proyecto) Instala paquetes para iOS.

---

## 🚀 Before you begin

- 📝 Keep in mind that this is a Flutter project. It's essential to update the packages at the start and ensure compatibility and performance on both platforms.

## 📦 Key packages

Before diving in, familiarize yourself with these packages:

- **Riverpod**: State management and dependency injection. [Learn more](https://riverpod.dev/docs/getting_started)
- **Freezed**: Code generator. [Learn more](https://pub.dev/packages/freezed)
- **Dio**: HTTP client. [Learn more](https://pub.dev/packages/dio)
- **EasyLocalization**: App translation manager. [Learn more](https://pub.dev/packages/easy_localization)
- **GoRouter**: Navigation management. [Learn more](https://pub.dev/packages/go_router)

## 📂 Project structure

- `src`
    - `core`
        - `base`: Base classes for views and state managers.
        - `base_widget`: Base widgets of the project.
        - `extensions`: Useful extensions.
        - `managers`: Core managers like EnvironmentManager, LoginStateProvider, and PreferencesManager.
        - `navigation`: App navigation definition.
        - `networking`: API call management.
        - `styles`: Pertaining to the UI system.
    - `flows`: Application flows.
        - `providers`
        - `states`
        - `ui`
    - `models`: Project classes.
    - `widgets`: Widgets used throughout the project.


## 🔧 Useful commands

- `flutter packages pub run build_runner build --delete-conflicting-outputs`: Initiates code generation.
- `flutter run --release`: Runs the app in release mode.
- `pod install`: (Must be in the project's iOS folder) Installs packages for iOS.
