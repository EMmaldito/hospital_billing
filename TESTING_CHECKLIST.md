# Testing Checklist for Hospital Billing System

## Pre-requisites
- Flutter SDK installed
- Android/iOS emulator or physical device
- Run `flutter pub get` to install dependencies

## Testing Steps

### 1. Dashboard
- [ ] App launches successfully
- [ ] Dashboard shows all 5 menu cards:
  - [ ] Patients (blue icon)
  - [ ] Categories (green icon)
  - [ ] Items (orange icon)
  - [ ] New Billing (purple icon)
  - [ ] Billing History (red icon)
- [ ] All cards are clickable

### 2. Patient Module Testing
- [ ] Navigate to Patients screen
- [ ] Click "Add" button
- [ ] Add patient with all fields:
  - Name: "John Doe"
  - Age: 45
  - Gender: "Male"
  - Contact: "09123456789"
  - Address: "123 Main St"
- [ ] Verify patient appears in list
- [ ] Edit patient information
- [ ] Delete patient (with confirmation dialog)
- [ ] Test validation: Try saving without name (should show error)
- [ ] Test age input only accepts numbers

### 3. Item Category Module Testing
- [ ] Navigate to Categories screen
- [ ] Verify 5 default categories exist:
  - Laboratory
  - Procedure / Operation
  - Non-Drugs
  - Drugs and Medicines
  - Miscellaneous
- [ ] Add new category: "X-Ray Services"
- [ ] Edit category name
- [ ] Delete custom category (with confirmation)
- [ ] Test validation: Try saving empty category name

### 4. Item Module Testing
- [ ] Navigate to Items screen
- [ ] Add item:
  - Name: "Blood Test - CBC"
  - Category: Laboratory
  - Price: 500.00
- [ ] Add another item:
  - Name: "Paracetamol 500mg"
  - Category: Drugs and Medicines
  - Price: 5.50
- [ ] Verify items show with category and price
- [ ] Edit item details
- [ ] Delete item (with confirmation)
- [ ] Test validation:
  - [ ] Try saving without name
  - [ ] Try saving without price
  - [ ] Try saving with negative price (should show error)
  - [ ] Try saving without selecting category

### 5. Billing Module Testing
#### Test Case 1: Simple Billing (No Discount)
- [ ] Navigate to New Billing
- [ ] Select patient
- [ ] Add item:
  - Select "Blood Test - CBC"
  - Quantity: 1
  - Unit Price: 500.00 (auto-loaded)
- [ ] Verify subtotal shows 500.00
- [ ] Verify total shows 500.00
- [ ] Save billing
- [ ] Verify success message

#### Test Case 2: Multiple Items with Edited Price
- [ ] Create new billing
- [ ] Select patient
- [ ] Add item 1:
  - Blood Test - CBC
  - Quantity: 2
  - Edit price to: 450.00
  - Subtotal should be: 900.00
- [ ] Add item 2:
  - Paracetamol
  - Quantity: 10
  - Price: 5.50
  - Subtotal should be: 55.00
- [ ] Verify total: 955.00
- [ ] Save billing

#### Test Case 3: Senior Citizen Discount
- [ ] Create new billing
- [ ] Select patient
- [ ] Add items totaling 1000.00
- [ ] Select discount: Senior Citizen (20%)
- [ ] Verify:
  - [ ] Total Amount: 1000.00
  - [ ] Discount: -200.00
  - [ ] Final Total: 800.00
- [ ] Save billing

#### Test Case 4: PWD Discount
- [ ] Create new billing
- [ ] Select patient
- [ ] Add items totaling 1500.00
- [ ] Select discount: PWD (20%)
- [ ] Verify:
  - [ ] Total Amount: 1500.00
  - [ ] Discount: -300.00
  - [ ] Final Total: 1200.00
- [ ] Save billing

#### Test Case 5: Remove Item Before Saving
- [ ] Create new billing
- [ ] Add 3 items
- [ ] Remove middle item using delete icon
- [ ] Verify totals recalculate correctly
- [ ] Save billing

#### Test Case 6: Validation Tests
- [ ] Try to save without selecting patient (should show error)
- [ ] Try to save without adding items (should show error)
- [ ] Try to add item with quantity 0 (should show error)
- [ ] Try to add item with negative quantity (should show error)
- [ ] Try to add item with negative price (should show error)

### 6. Billing History & Reports Testing
- [ ] Navigate to Billing History
- [ ] Verify total income displays at top
- [ ] Verify all saved billings appear in list
- [ ] Click on a billing entry
- [ ] Verify billing details dialog shows:
  - [ ] Patient information
  - [ ] Date and time
  - [ ] List of items with quantities and prices
  - [ ] Total amount
  - [ ] Discount (if any)
  - [ ] Final total
- [ ] Verify discounts show correctly (Senior Citizen/PWD)
- [ ] Close dialog

### 7. Data Persistence Testing
- [ ] Close app completely
- [ ] Reopen app
- [ ] Verify all data persists:
  - [ ] Patients
  - [ ] Categories
  - [ ] Items
  - [ ] Billing history

### 8. Edge Cases
- [ ] Test with empty patient name (should show "?" in avatar)
- [ ] Test with very long patient name
- [ ] Test with very large quantities (e.g., 999)
- [ ] Test with decimal prices (e.g., 123.45)
- [ ] Test with zero price items
- [ ] Navigate back and forth between screens

## Expected Results
✅ All tests should pass
✅ No crashes or errors
✅ All validations work correctly
✅ Data persists across app restarts
✅ Calculations are accurate
✅ UI is responsive and user-friendly

## Notes
- All currency values should display as ₱XX.XX format
- Dates should display in readable format (e.g., "Feb 11, 2026 01:56 PM")
- Confirmation dialogs should appear for delete operations
- Success/error messages should appear as SnackBars at bottom of screen
