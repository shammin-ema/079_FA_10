# Copilot Instructions for signup_signin_app_ui

## Project Overview
- This is a Flutter application for signup/signin and CRUD operations on notes.
- Main logic is in `lib/`:
  - `main.dart`: App entry point.
  - `auth_screen/`: Contains UI pages for authentication and notes (`note_page.dart`, `signin_page.dart`, `signup_page.dart`).
  - `auth_sir/`: Contains authentication service logic (`auth_service.dart`).
  - `DB/`: Contains database logic for notes (`notes_database.dart`).
  - `ui_parts/`: Reusable UI components (buttons, input boxes, backgrounds).

## Architecture & Data Flow
- UI pages interact with database/service classes via direct method calls (e.g., `NotesDatabase` for CRUD).
- Data flows from UI (user input) → service/database → UI (display via `StreamBuilder`).
- No complex state management; relies on Flutter's built-in state and controllers.

## Developer Workflows
- **Build:** Use `flutter run` or IDE run button.
- **Test:** Run widget tests in `test/widget_test.dart` with `flutter test`.
- **Debug:** Use IDE or `flutter run --debug`.
- **Database:** All note CRUD operations are handled in `notes_database.dart` and called from UI pages.

## Project-Specific Patterns
- Notes are managed via a custom database class (`NotesDatabase`).
- UI pages use `StreamBuilder` to listen for live updates from the database.
- Dialogs for note creation use `TextEditingController` and show feedback via `ScaffoldMessenger`.
- All navigation and dialogs use Flutter's standard patterns.

## Integration Points
- No external backend; all data is local (likely using SQLite or similar via `notes_database.dart`).
- No third-party state management (e.g., Provider, Bloc) detected.
- Asset images are in `assets/` and referenced in UI.

## Conventions
- All Dart code is in `lib/`.
- UI logic and database/service logic are separated by directory.
- Reusable widgets are in `ui_parts/`.
- Use English for code/comments, but UI text can be localized (Bangla supported).

## Example Patterns
- To add a note: call `notesdb.insertNotes(text)` from UI, then clear controller and show a snackbar.
- To fetch notes: use `StreamBuilder(stream: notesdb.notesTable.stream(primaryKey: ['id']))` in UI.
- To show dialogs: use `showDialog(context: ..., builder: ...)` with actions for save/cancel.

## Key Files
- `lib/auth_screen/note_page.dart`: Main note CRUD UI.
- `lib/DB/notes_database.dart`: Note database logic.
- `lib/auth_sir/auth_service.dart`: Authentication logic.
- `lib/ui_parts/`: Custom widgets for UI.

---
For more details, see `README.md` or explore the `lib/` directory for code structure and patterns.
