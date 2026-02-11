# Hospital Billing System

A mobile application for managing hospital billing operations built with Flutter and SQLite.

## Features

### 1. Patient Module
- Add, edit, and manage patient information
- Display a list of patients with details
- Patient selection for billing

### 2. Item Category Module
- Pre-configured categories:
  - Laboratory
  - Procedure / Operation
  - Non-Drugs
  - Drugs and Medicines
  - Miscellaneous
- Add, edit, and delete custom categories

### 3. Item Module
- Manage billable items under each category
- Store item name and unit price
- Assign items to categories

### 4. Billing Module
- Create billing statements for selected patients
- Add multiple items to a single bill
- Edit unit prices before adding to bill
- Enter quantity and calculate subtotals automatically
- Display all added items with quantity, unit price, and subtotal
- Remove items before finalizing
- Apply discounts:
  - Senior Citizen Discount (20%)
  - PWD Discount (20%)
- View total before discount, discount amount, and final total
- Save finalized bills to history

### 5. Report Module
- View billing statements with:
  - Patient information
  - List of items with details
  - Total amounts and discounts
  - Final total
- Billing history with all transactions
- Total accumulated income report

### 6. Validation
- Quantity must be greater than zero
- Unit price must not be negative
- Required fields validation
- Appropriate error messages

## Getting Started

### Prerequisites
- Flutter SDK (3.10.4 or higher)
- Android Studio / VS Code
- Android SDK for Android development

### Installation

1. Clone the repository
```bash
git clone https://github.com/denzkie14/billing_exam.git
cd billing_exam
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the application
```bash
flutter run
```

## Database

The application uses SQLite (via sqflite package) for local data storage with the following tables:
- `patients` - Patient information
- `item_categories` - Item categories
- `items` - Billable items
- `billings` - Billing transactions
- `billing_items` - Items in each billing transaction

## Project Structure

```
lib/
├── main.dart                 # Application entry point and dashboard
├── models/                   # Data models
│   ├── patient.dart
│   ├── item_category.dart
│   ├── item.dart
│   ├── billing.dart
│   └── billing_item.dart
├── database/                 # Database operations
│   └── database_helper.dart
└── screens/                  # UI screens
    ├── patients_screen.dart
    ├── categories_screen.dart
    ├── items_screen.dart
    ├── billing_screen.dart
    └── billing_history_screen.dart
```

## Dependencies

- `sqflite` - SQLite database
- `path_provider` - File system paths
- `path` - Path manipulation
- `intl` - Internationalization and date formatting

## Usage

1. **Add Patients**: Navigate to Patients screen and add patient information
2. **Setup Categories**: Categories are pre-configured, but you can add custom ones
3. **Add Items**: Add billable items with prices under each category
4. **Create Billing**: 
   - Select a patient
   - Add items with quantities
   - Apply discount if applicable
   - Save the billing
5. **View History**: Check all billing transactions and total income

## License

This project is created for educational purposes.
