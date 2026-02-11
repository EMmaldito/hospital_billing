# Quick Start Guide - Hospital Billing System

## Prerequisites
- Flutter SDK 3.10.4 or higher
- Android Studio or VS Code with Flutter extensions
- Android SDK for Android development
- iOS SDK for iOS development (Mac only)

## Installation Steps

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the Application
```bash
# For Android
flutter run

# For iOS (Mac only)
flutter run -d ios

# For Web (if needed)
flutter run -d chrome
```

### 3. Build for Production

#### Android APK
```bash
flutter build apk --release
```

#### Android App Bundle
```bash
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

## First Time Setup

When you first run the application:

1. **The database will be automatically created** with 5 default categories:
   - Laboratory
   - Procedure / Operation
   - Non-Drugs
   - Drugs and Medicines
   - Miscellaneous

2. **Start by adding data in this order**:
   - Add Patients
   - Add Items (they will use the default categories)
   - Create Billings

## Quick Usage Guide

### Adding a Patient
1. Tap "Patients" on the dashboard
2. Tap the "+" button
3. Fill in patient details (Name is required)
4. Tap "Save"

### Adding Items
1. Tap "Items" on the dashboard
2. Tap the "+" button
3. Enter item name and price
4. Select a category
5. Tap "Save"

### Creating a Bill
1. Tap "New Billing" on the dashboard
2. Select a patient from the dropdown
3. Tap "Add Item"
4. Select an item, enter quantity
5. Adjust price if needed
6. Tap "Add"
7. Repeat steps 3-6 for more items
8. Select discount type if applicable (Senior Citizen or PWD = 20% off)
9. Tap "Save Billing"

### Viewing Reports
1. Tap "Billing History" on the dashboard
2. See total income at the top
3. Tap any billing to view detailed statement

## Features Overview

### Patient Module
- Add, edit, delete patients
- Store name, age, gender, contact, address

### Item Category Module
- Pre-configured with 5 categories
- Add custom categories
- Edit/delete categories

### Item Module
- Add billable items with prices
- Assign to categories
- Edit/delete items

### Billing Module
- Select patient
- Add multiple items
- Edit prices per billing
- Apply 20% discount (Senior/PWD)
- Auto-calculate totals

### Reports Module
- View all billing history
- See total accumulated income
- View detailed billing statements

## Troubleshooting

### Issue: "flutter: command not found"
**Solution**: Install Flutter SDK and add to PATH

### Issue: Dependencies not resolving
**Solution**: Run `flutter pub get` again or `flutter pub upgrade`

### Issue: Android build fails
**Solution**: 
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Issue: iOS build fails (Mac)
**Solution**:
```bash
cd ios
pod install
cd ..
```

## Testing

Run the automated tests:
```bash
flutter test
```

For comprehensive manual testing, follow the TESTING_CHECKLIST.md file.

## Database Location

The SQLite database is stored in the app's local storage:
- Android: `/data/data/com.example.billing_exam/databases/hospital_billing.db`
- iOS: `Library/Application Support/hospital_billing.db`

To reset the database, simply uninstall and reinstall the app.

## Support

For issues or questions:
1. Check IMPLEMENTATION_SUMMARY.md for technical details
2. Review TESTING_CHECKLIST.md for testing scenarios
3. Check the code comments in the source files

## License

This project is for educational purposes.
