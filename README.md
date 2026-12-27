# Meal Recipes – Lab Exercise 2

A Flutter application for browsing and searching meal recipes using TheMealDB API.

## Features

- Browse meal categories with images and descriptions.
- Search meal categories.
- Browse meals by category in a grid layout.
- Search meals within a selected category.
- View recipe details, ingredients, instructions and YouTube links.
- Discover random recipes.

## Technologies

- Flutter
- Dart
- TheMealDB API

## Getting Started

```bash
flutter pub get
flutter run
```

## Screenshots

### Categories

<img src="screenshots/categories.webp" width="250">
<img src="screenshots/category_search.webp" width="250">

### Meals

<img src="screenshots/meals.webp" width="250">
<img src="screenshots/meal_search.webp" width="250">

### Recipe Details and Random Recipe

<img src="screenshots/recipe_details.webp" width="250">
<img src="screenshots/random_recipe.webp" width="250">

# Lab Exercise 3 – Application Extension

The application from Lab Exercise 2 has been extended
with favorite recipes, Firebase integration and daily
push notifications.

## New Features

- Add and remove favorite recipes.
- View favorite recipes on a dedicated screen.
- Firebase integration.
- Daily push notifications scheduled through Firebase
  Cloud Messaging, reminding users to discover a random recipe.
- Notification display in foreground and background.

## Additional Technologies

- Provider
- Firebase Core
- Firebase Cloud Messaging
- Flutter Local Notifications

## Notifications

Daily push notifications are scheduled through the Firebase
Console using a recurring notification campaign.

Firebase Cloud Messaging delivers notifications to the
application. Flutter Local Notifications is used to display
incoming notifications while the application is in the foreground.

## Screenshots

### Favorite Recipes

<img src="screenshots/meal_favorites.webp" width="250">
<img src="screenshots/favorites.webp" width="250">

### Notifications

<img src="screenshots/notification_permission.webp" width="250">
<img src="screenshots/daily_notification.webp" width="250">

### Firebase Notification Campaign

<img src="screenshots/firebase_campaign.webp" width="600">

## Firebase Setup

Firebase configuration files are excluded from version control.

To configure Firebase for the project, run:

```bash
flutter pub get
flutterfire configure
flutter run
```

Firebase CLI and FlutterFire CLI must be installed.
Android SDK 37 is required to compile the application.

To enable daily push notifications, create a recurring
notification campaign in the Firebase Console.