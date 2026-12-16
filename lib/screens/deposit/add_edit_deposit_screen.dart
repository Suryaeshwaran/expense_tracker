import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';

class AddEditDepositScreen extends StatefulWidget {
  final DepositEntry? existing;
  const AddEditDepositScreen({super.key, this.existing});

  @override
  State<AddEditDepositScreen> createState() => _AddEditDepositScreenState();
}

class _AddEditDepositScreenState extends State<AddEditDepositScreen> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _date;
  final _forWhatController = TextEditingController();
  final _amountController = TextEditingController();
  final _remarksController = TextEditingController();
  int? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _date = e?.date ?? DateTime.now();
    _forWhatController.text = e?.forWhat ?? '';
    _amountController.text = e != null ? e.amount.toString() : '';
    _remarksController.text = e?.remarks ?? '';
    _selectedCategoryId = e?.categoryId;
  }

  @override
  void dispose() {
    _forWhatController.dispose();
    _amountController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2015),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save(AppDatabase db) async {
    final formValid = _formKey.currentState!.validate();
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }
    if (!formValid) return;

    final amount = double.parse(_amountController.text);
    final remarksText = _remarksController.text.trim();

    final entry = DepositEntriesCompanion(
      id: widget.existing != null
          ? Value(widget.existing!.id)
          : const Value.absent(),
      forWhat: Value(_forWhatController.text.trim()),
      amount: Value(amount),
      categoryId: Value(_selectedCategoryId!),
      date: Value(_date),
      remarks: Value(remarksText.isEmpty ? null : remarksText),
    );

    if (widget.existing != null) {
      await db.updateDeposit(entry);
    } else {
      await db.addDeposit(entry);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();
    final isEditing = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Deposit' : 'Add Deposit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _forWhatController,
                decoration: const InputDecoration(labelText: 'For what'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a description' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                tileColor: AppColors.cardBackground,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                title: const Text('Date'),
                subtitle: Text(
                  '${_date.day.toString().padLeft(2, '0')}/'
                  '${_date.month.toString().padLeft(2, '0')}/${_date.year}',
                ),
                trailing: const Icon(Icons.calendar_today, color: AppColors.accent),
                onTap: _pickDate,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Amount', prefixText: '\u20b9 '),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter amount';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Enter a valid amount';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              StreamBuilder<List<Category>>(
                stream: db.watchCategoriesByType('deposit'),
                builder: (context, snapshot) {
                  final cats = snapshot.data ?? [];
                  return DropdownButtonFormField<int>(
                    initialValue: _selectedCategoryId,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: cats
                        .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedCategoryId = v),
                  );
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _remarksController,
                decoration: const InputDecoration(labelText: 'Remarks (optional)'),
                maxLines: 2,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () => _save(db),
                child: Text(isEditing ? 'Update' : 'Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
