import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/patient.dart';
import '../models/item.dart';
import '../models/billing.dart';
import '../models/billing_item.dart';

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  Patient? _selectedPatient;
  List<Patient> _patients = [];
  List<Item> _items = [];
  List<_BillingLineItem> _billingItems = [];
  String? _discountType;
  double _totalAmount = 0.0;
  double _discountAmount = 0.0;
  double _finalTotal = 0.0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final patients = await _dbHelper.getPatients();
    final items = await _dbHelper.getItems();
    setState(() {
      _patients = patients;
      _items = items;
    });
  }

  void _calculateTotals() {
    _totalAmount = _billingItems.fold(0.0, (sum, item) => sum + item.subtotal);

    if (_discountType == 'Senior Citizen' || _discountType == 'PWD') {
      _discountAmount = _totalAmount * 0.20;
    } else {
      _discountAmount = 0.0;
    }

    _finalTotal = _totalAmount - _discountAmount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Billing'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPatientSelection(),
            const SizedBox(height: 16),
            _buildAddItemButton(),
            const SizedBox(height: 16),
            _buildBillingItemsList(),
            const SizedBox(height: 16),
            _buildDiscountSection(),
            const SizedBox(height: 16),
            _buildTotalSection(),
            const SizedBox(height: 24),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientSelection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Patient *',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<Patient>(
              value: _selectedPatient,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              hint: const Text('Choose a patient'),
              items: _patients.map((patient) {
                return DropdownMenuItem(
                  value: patient,
                  child: Text(patient.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedPatient = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddItemButton() {
    return ElevatedButton.icon(
      onPressed: _showAddItemDialog,
      icon: const Icon(Icons.add),
      label: const Text('Add Item'),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
      ),
    );
  }

  Widget _buildBillingItemsList() {
    if (_billingItems.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Center(child: Text('No items added yet')),
        ),
      );
    }

    return Card(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[200],
            child: const Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Item',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Qty',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Price',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Subtotal',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(width: 48),
              ],
            ),
          ),
          ..._billingItems.map(
            (item) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(flex: 3, child: Text(item.itemName)),
                  Expanded(flex: 1, child: Text(item.quantity.toString())),
                  Expanded(
                    flex: 2,
                    child: Text('₱${item.unitPrice.toStringAsFixed(2)}'),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text('₱${item.subtotal.toStringAsFixed(2)}'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _billingItems.remove(item);
                        _calculateTotals();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Discount',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _discountType,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              hint: const Text('No Discount'),
              items: const [
                DropdownMenuItem(value: null, child: Text('No Discount')),
                DropdownMenuItem(
                  value: 'Senior Citizen',
                  child: Text('Senior Citizen (20%)'),
                ),
                DropdownMenuItem(value: 'PWD', child: Text('PWD (20%)')),
              ],
              onChanged: (value) {
                setState(() {
                  _discountType = value;
                  _calculateTotals();
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSection() {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Amount:', style: TextStyle(fontSize: 16)),
                Text(
                  '₱${_totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            if (_discountAmount > 0) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Discount ($_discountType):',
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    '-₱${_discountAmount.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 16, color: Colors.red),
                  ),
                ],
              ),
            ],
            const Divider(thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Final Total:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '₱${_finalTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: _saveBilling,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        backgroundColor: Colors.blue,
      ),
      child: const Text('Save Billing', style: TextStyle(fontSize: 18)),
    );
  }

  void _showAddItemDialog() {
    if (_items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No items available. Please add items first.'),
        ),
      );
      return;
    }

    Item? selectedItem;
    final quantityController = TextEditingController(text: '1');
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Item'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<Item>(
                  value: selectedItem,
                  decoration: const InputDecoration(labelText: 'Select Item *'),
                  items: _items.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(
                        '${item.name} (₱${item.unitPrice.toStringAsFixed(2)})',
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setDialogState(() {
                      selectedItem = value;
                      priceController.text = value?.unitPrice.toString() ?? '';
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: quantityController,
                  decoration: const InputDecoration(labelText: 'Quantity *'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Unit Price *'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (selectedItem == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select an item')),
                  );
                  return;
                }

                final quantity = int.tryParse(quantityController.text);
                if (quantity == null || quantity <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Quantity must be greater than zero'),
                    ),
                  );
                  return;
                }

                final price = double.tryParse(priceController.text);
                if (price == null || price < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Unit price must not be negative'),
                    ),
                  );
                  return;
                }

                setState(() {
                  _billingItems.add(
                    _BillingLineItem(
                      itemId: selectedItem!.id!,
                      itemName: selectedItem!.name,
                      quantity: quantity,
                      unitPrice: price,
                      subtotal: quantity * price,
                    ),
                  );
                  _calculateTotals();
                });

                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  void _saveBilling() {
    if (_selectedPatient == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a patient')));
      return;
    }

    if (_billingItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one item')),
      );
      return;
    }

    final billing = Billing(
      patientId: _selectedPatient!.id!,
      dateTime: DateTime.now(),
      totalAmount: _totalAmount,
      discountType: _discountType,
      discountAmount: _discountAmount,
      finalTotal: _finalTotal,
    );

    _dbHelper.insertBilling(billing).then((billingId) async {
      for (var item in _billingItems) {
        await _dbHelper.insertBillingItem(
          BillingItem(
            billingId: billingId,
            itemId: item.itemId,
            itemName: item.itemName,
            quantity: item.quantity,
            unitPrice: item.unitPrice,
            subtotal: item.subtotal,
          ),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Billing saved successfully')),
        );
        Navigator.pop(context);
      }
    });
  }
}

class _BillingLineItem {
  final int itemId;
  final String itemName;
  final int quantity;
  final double unitPrice;
  final double subtotal;

  _BillingLineItem({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });
}
