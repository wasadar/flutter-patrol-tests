# Test Flutter App

This is a Flutter test application with examples of Flutter and Patrol tests. The project structure is as follows: lib/ contains the main application code, test/ holds unit and widget tests, and integration_test/ includes integration tests using Patrol.

To set up the project, first install the Flutter SDK (https://docs.flutter.dev/get-started/install
) and then get the project dependencies:

```flutter pub get```

To run the application:

```flutter run```

To run tests, use the following commands. For unit and widget tests:

```flutter test integration_test/app_test.dart```

For integration tests with Patrol:

```patrol test -t integration_test/example_test.dart```