# Notice 101 – Notice Board App

A Flutter-based notice board application built as part of the Notice 101 assessment.

## Features

- Display notices in a clean, organized list.
- Expand notices by tapping on them.
- Automatically mark notices as read.
- Optimistic mark-as-read with rollback on failure.
- Mark all notices as read.
- Filter notices by All, Unread, Exams, and Classes.
- Pull-to-refresh functionality.
- Loading skeleton, error, and empty states.
- Retry failed requests.
- English and Bangla language support.
- Local persistence of read status.
- Debug options to simulate one-time API failures.

## Technologies Used

- Flutter & Dart
- Riverpod with Code Generation
- Dio
- Freezed
- GoRouter
- Easy Localization
- Skeletonizer
- GetStorage

## How to Run

1. Clone the repository:

   ```bash
   git clone YOUR_GITHUB_REPOSITORY_URL
   ```

2. Navigate to the project:

   ```bash
   cd assessment
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Generate required files:

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

5. Run the application:

   ```bash
   flutter run
   ```

## Architecture & Key Decisions

- Used feature-based Clean Architecture with Data, Domain, and Presentation layers.
- Kept UI screens independent of the data layer.
- Used Riverpod for state management.
- Used a repository pattern to separate data access from business logic.
- Used Dio with a mock interceptor to simulate API requests.
- Used Freezed and JSON serialization for data models.
- Used local storage to preserve read status after app restart.
- Implemented optimistic updates with rollback when saving fails.
- Added a debug option to simulate one-time load and save failures.

## What I Cut

- Real backend integration because the assessment uses a mock API.
- User authentication and account management.
- Push notifications.
- Additional screens and advanced notice management features.

## What I Would Improve With More Time

- Integrate a real backend API.
- Add unit and widget tests.
- Improve accessibility and UI animations.
- Add pagination for a large number of notices.
- Add more robust offline support.
- Improve error monitoring and logging.

## Screenshots

## Screenshots

### Notice Board
<img width="422" height="923" alt="Screenshot 2026-12-09 162159" src="https://github.com/user-attachments/assets/5347b6d8-ac34-4f8b-94cc-8abc793a42a8" />


### Notice Details
<img width="422" height="917" alt="image" src="https://github.com/user-attachments/assets/d8e4b246-6c8f-4d07-ba94-0c94a57655b0" />


### Loading State
<img width="412" height="897" alt="image" src="https://github.com/user-attachments/assets/00a5fd08-b16d-4959-8e24-9f7e0911e472" />


### Error State
<img width="410" height="925" alt="Screenshot 2026-12-09 162321" src="https://github.com/user-attachments/assets/dbfdf418-2523-433c-8365-a2821ae7f61a" />





*Update the image paths and filenames according to the screenshots in your repository.*

## Screen Recording

A screen recording demonstrating the application is included here:

https://github.com/dev-shaon/Assessment/issues/7

## AI Usage Log

All prompts used during AI-assisted development are documented separately in:

[AI_USAGE_LOG.md](AI_USAGE_LOG.md)

## Code Quality

The project was formatted and analyzed using:

```bash
dart format .
flutter analyze
```

**Expected result:** No issues found.

## Author

Developed as part of the Notice 101 Flutter assessment.
