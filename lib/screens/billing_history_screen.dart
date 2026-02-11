import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';
import '../models/billing.dart';
// import '../models/patient.dart';
// import '../models/billing_item.dart';

class BillingHistoryScreen extends StatefulWidget {
  const BillingHistoryScreen({super.key});

  @override
  State<BillingHistoryScreen> createState() => _BillingHistoryScreenState();
}

class _BillingHistoryScreenState extends State<BillingHistoryScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Billing> _billings = [];
  double _totalIncome = 0.0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final billings = await _dbHelper.getBillings();
    final totalIncome = await _dbHelper.getTotalIncome();
    setState(() {
      _billings = billings;
      _totalIncome = totalIncome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Billing History'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            color: Colors.green[50],
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Income:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '₱${_totalIncome.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _billings.isEmpty
                ? const Center(child: Text('No billing records found'))
                : ListView.builder(
                    itemCount: _billings.length,
                    itemBuilder: (context, index) {
                      final billing = _billings[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text('Billing #${billing.id}'),
                          subtitle: Text(
                            DateFormat(
                              'MMM dd, yyyy hh:mm a',
                            ).format(billing.dateTime),
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '₱${billing.finalTotal.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              if (billing.discountType != null)
                                Text(
                                  billing.discountType!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.red,
                                  ),
                                ),
                            ],
                          ),
                          onTap: () => _showBillingDetails(billing),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showBillingDetails(Billing billing) async {
    final patient = await _dbHelper.getPatient(billing.patientId);
    final items = await _dbHelper.getBillingItems(billing.id!);

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Billing Statement #${billing.id}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildReportSection('Patient Information', [
                'Name: ${patient?.name ?? 'N/A'}',
                'Age: ${patient?.age ?? 'N/A'}',
                'Gender: ${patient?.gender ?? 'N/A'}',
                'Contact: ${patient?.contactNumber ?? 'N/A'}',
              ]),
              const Divider(),
              _buildReportSection('Date & Time', [
                DateFormat('MMMM dd, yyyy hh:mm a').format(billing.dateTime),
              ]),
              const Divider(),
              const Text(
                'Items',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.itemName),
                            Text(
                              '${item.quantity} x ₱${item.unitPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '₱${item.subtotal.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(),
              _buildAmountRow('Total Amount:', billing.totalAmount),
              if (billing.discountType != null) ...[
                _buildAmountRow(
                  'Discount (${billing.discountType}):',
                  -billing.discountAmount,
                  color: Colors.red,
                ),
              ],
              const Divider(thickness: 2),
              _buildAmountRow(
                'Final Total:',
                billing.finalTotal,
                isBold: true,
                color: Colors.green,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildReportSection(String title, List<String> lines) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        ...lines.map((line) => Text(line)),
      ],
    );
  }

  Widget _buildAmountRow(
    String label,
    double amount, {
    bool isBold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
            ),
          ),
          Text(
            '₱${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
