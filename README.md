# CSC 307 Holiday Assignment - Four Flutter Apps

| | |
|---|---|
| **Full name** | Muritala Fawas Ayomide |
| **Matric no.** | 25/10MSC132 |
| **Department / Level** | Computer Science, 300 Level |
| **Flutter version** | 3.50.4 (stable), Dart 3.14.4 |

## Apps

| Folder | App | What it does |
|---|---|---|
| `app1_profile_card/` | Student Digital ID & Profile Card | Responsive profile (avatar, name, matric no., department, level, bio, contact list) with a working Light/Dark toggle. Tap a contact to copy it. |
| `app2_unit_converter/` | Smart Unit & CGPA Calculator | Tab 1: unit converter (Length, Mass, Volume, Temperature, swap button, live result). Tab 2: CGPA calculator (5.0 scale) with add/remove courses and input validation. |
| `app3_expense_tracker/` | Personal Expense & Budget Tracker | Home summary (income, expense, balance), Add Transaction screen (category + date picker), filter by type and category, swipe-to-delete with Undo SnackBar. |
| `app4_notes_app/` | Offline Notes & Task Manager | Create / read / edit / delete notes and tasks, live search, filter chips, and local persistence with `shared_preferences` (data survives restarts). |

## Screenshots

| App | Screenshot 1 | Screenshot 2 |
|---|---|---|
| App 1 - Profile Card | ![App 1 light mode](app1_profile_card/screenshots/light.png) | ![App 1 dark mode](app1_profile_card/screenshots/dark.png) |
| App 2 - Unit & CGPA | ![App 2 unit converter](app2_unit_converter/screenshots/units.png) | ![App 2 CGPA calculator](app2_unit_converter/screenshots/cgpa.png) |
| App 3 - Expense Tracker | ![App 3 home](app3_expense_tracker/screenshots/home.png) | ![App 3 add transaction](app3_expense_tracker/screenshots/add.png) |
| App 4 - Notes | ![App 4 notes list](app4_notes_app/screenshots/list.png) | ![App 4 editor](app4_notes_app/screenshots/editor.png) |

## How to run

Tested with Flutter 3.50.4 (stable). Each app is a separate Flutter project, so run it from inside its own folder:

    cd app1_profile_card      # or app2_..., app3_..., app4_...
    flutter pub get
    flutter run

## Tests

    cd app2_unit_converter
    flutter test

This runs the unit converter and CGPA logic tests. Each app also has its own `test/widget_test.dart`.

## Project structure

Every app follows the same layout inside `lib/`: `models/` (data classes), `screens/` (full pages), `widgets/` (reusable pieces), plus `state/`, `services/`, `logic/`, `utils/` or `constants/` where needed.