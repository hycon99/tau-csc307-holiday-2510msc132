#!/usr/bin/env bash
# One-time setup: generates the android/ios/web folders for each app,
# downloads packages and runs the analyzer. Run from the repo root.
set -e

for app in app1_profile_card app2_unit_converter app3_expense_tracker app4_notes_app; do
  echo "=== $app ==="
  (
    cd "$app"
    flutter create . --project-name "$app" --org com.tau.csc307 --platforms=android,ios,web
    flutter pub get
    flutter analyze
  )
done

echo "Done. Now run: flutter --version  (copy it into README.md)"
