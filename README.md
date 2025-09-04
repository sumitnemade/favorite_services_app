# Favorite Services App

A Flutter app that displays services from an API with favorite functionality and local persistence.

## Features

- Service list with pagination
- Favorite/unfavorite services with local storage
- Tabbed interface (All Services / Favorites)
- Clean architecture with Cubit state management

## How to Run

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Generate code**:
   ```bash
   flutter packages pub run build_runner build
   ```

3. **Run the app**:
   ```bash
   flutter run
   ```

## How to Test

1. **Run widget tests**:
   ```bash
   flutter test
   ```

2. **Run integration tests**:
   ```bash
   flutter test integration_test/
   ```

## API

Uses JSONPlaceholder API (`https://jsonplaceholder.typicode.com/posts`) for demo data.