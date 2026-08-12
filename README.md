# Expense Tracker — Income/Expense Module (v1)

This is the first slice of the app: Income and Expense recording, with
category-tagged, date-primary list views. Credits, Deposits, Dashboard,
and Monthly Summary come next.

## What's included

```
lib/
  database/
    tables.dart          -> Categories, IncomeEntries, ExpenseEntries (Drift tables)
    app_database.dart    -> AppDatabase: DAOs, default-category seeding
  theme/
    app_theme.dart        -> Colors (white bg, green text, light blue accents) + ThemeData
  widgets/
    transaction_card.dart -> Shared list card: Date -> Amount -> Category -> Remarks
  screens/
    home_screen.dart              -> Bottom nav: Income / Expense tabs
    income_list_screen.dart       -> Income list (tap = edit, long-press = delete)
    add_edit_income_screen.dart   -> Add/Edit income form
    expense_list_screen.dart      -> Expense list (tap = edit, long-press = delete)
    add_edit_expense_screen.dart  -> Add/Edit expense form
  main.dart               -> App entry point
pubspec.yaml
```

## How to run

1. Create a new Flutter project (or copy these files into your existing
   `Tenant Manager`-style project skeleton — this one is standalone):
   ```
   flutter create expense_tracker
   ```
2. Replace the generated `pubspec.yaml` and `lib/` folder with the ones here.
3. Install dependencies:
   ```
   flutter pub get
   ```
4. Generate the Drift database code (this creates `app_database.g.dart`,
   which is required and not included here since it's auto-generated):
   ```
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Run on an Android device/emulator:
   ```
   flutter run
   ```

## Notes

- Default categories (Income + Expense, as you specified) are seeded
  automatically the first time the local SQLite DB is created.
- Amount fields validate for positive numeric input before saving.
- Long-press a list card to delete; tap to edit.
- Category management (add/edit/delete with the "block if in use" rule)
  isn't wired into a screen yet — the DB layer (`addCategory`,
  `deleteCategory`, `categoryInUse`) is ready for it when we build that
  screen alongside Deposits.
# expense_tracker
