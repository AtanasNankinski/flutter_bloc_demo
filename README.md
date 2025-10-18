<p align="center">
  <img src="./readme_resources/Flutter_Bloc_Demo_App.png" alt="HeaderImage">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/WIP-red?label=status" alt="Static Badge">
</p>

# 🔧 _Flutter Bloc Demo_ 🔨 

Flutter Bloc Demo is mobile application writen on [Flutter](https://flutter.dev/) that aims to implements simple features using [Bloc state management](https://bloclibrary.dev/), proper architectural and design patterns. By implementing simple features it is easier to trace the implementation and use of the overall architecture, making it perfect as sample app for future references.  

## Key Features
**❗❗❗ NOTE: Some of the key features might be missing or not yet fully implemented ❗❗❗**
### Main App Features
- App Icon and SplashScreen.
- Onboarding screen displayed to the user upon initial app entry.
- Authentication enforced by auto_router's [guard](https://pub.dev/packages/auto_route#route-guards) functionallity and watched by [dio](https://pub.dev/packages/dio) interceptor.
- Home Screen with some app information.
- Counter/Calculator.
- Timer with different actions.
- Todo's accessed from API call.
### Important Structural Implementations
- Routing, nested screen's and navigation + Bottom Navigation Bar using [auto_route](https://pub.dev/packages/auto_route).
- Bloc state management implemented in the form of [MVI](https://medium.com/@vignarajj/embracing-mvi-architecture-in-flutter-a-comprehensive-guide-df7e4eb16790) architecture.
- Localization using [intl](https://pub.dev/packages/intl).
- Proper Theme setup for the application.

![structure image](/readme_resources/app_features.png)

## App directory structure

```text
lib/
├── presentation/
│   └── feature/
│       ├── cubit/
│       │   ├── example_cubit.dart
│       │   ├── example_state.dart
│       │   └── example_events.dart
│       ├── components/
│       ├── view/
│       │   └── example_view.dart
│       └── example_page.dart
│
├── domain/
│   └── repositories/
│       └── repository.dart
│
├── data/
│   ├── repositories/
│   │   └── repository_impl.dart
│   ├── services/
│   │   └── local_storage_service.dart
│   └── models/
│       └── todo.dart
│
├── shared/
│   ├── components/
│   ├── extentions/
│   ├── router/
│   └── style/
│
├── app_observer.dart
├── main.dart
├── demo_app.dart
│
```

## Packages
**❗❗❗ NOTE: If package version is not specified that means the package is planned to be used but is not yet included in the project ❗❗❗**

| Package | Version |
| ------ | ------ |
| [flutter_bloc](https://pub.dev/packages/flutter_bloc) | ^9.1.1 |
| [auto_route](https://pub.dev/packages/auto_route) | ^10.1.2 |
| [intl](https://pub.dev/packages/intl) |  |
| [equatable](https://pub.dev/packages/equatable) | ^2.0.7 |
| [dio](https://pub.dev/packages/dio) |  |
| [get_it](https://pub.dev/packages/get_it) | ^8.2.0 |
| [injectable](https://pub.dev/packages/injectable) | ^2.5.2 |
| [json_serializable](https://pub.dev/packages/json_serializable) |  |
| [uuid](https://pub.dev/packages/uuid) | ^4.5.1 |

## Installation and Usage

Due to the generated files not being pushed to the git repository in order to build the project a build_runner command must be called first.

Either run this command for one time build:
```bash
dart run build_runner build --delete-conflicting-outputs
```

Or this one to watch for changes and build when such are detected:
```bash
dart run build_runner watch --delete-conflicting-outputs
```