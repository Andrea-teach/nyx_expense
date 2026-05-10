import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../../state/finance_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _amountCtrl = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  String _selectedCategory = 'Electronics';
  String _selectedCurrency = 'MYR (RM)';
  String _selectedPayment = 'Online Banking';
  DateTime _selectedDate = DateTime.now();
  File? _receiptImage;

  final _categories = ['Electronics', 'Shopping', 'Food', 'Education', 'Transport', 'Entertainment'];
  final _currencies = ['MYR (RM)', 'USD (\$)', 'SGD (S\$)', 'EUR (€)'];
  final _paymentMethods = ['Online Banking', 'Credit Card', 'Debit Card', 'Cash', 'E-Wallet'];

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (pickedFile != null) {
        setState(() {
          _receiptImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppTheme.purple,
            onPrimary: Colors.white,
            surface: AppTheme.card,
            onSurface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _saveExpense() {
    final double? amount = double.tryParse(_amountCtrl.text);
    if (amount != null && amount > 0) {
      Provider.of<FinanceState>(context, listen: false).addExpense(amount);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppTheme.purple,
          content: Text('Expense Saved successfully!', style: GoogleFonts.poppins()),
        ),
      );
      Navigator.pushReplacementNamed(context, '/expenses');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    // FIXED: Changed pop to pushReplacementNamed to prevent black screen
                    onTap: () => Navigator.pushReplacementNamed(context, '/home'),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Text('Add Expense', style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('TRANSACTION DATE'),
                    const SizedBox(height: 8),
                    _dateTile(),
                    const SizedBox(height: 20),

                    _label('CATEGORY'),
                    const SizedBox(height: 8),
                    _DropdownField(
                      value: _selectedCategory,
                      items: _categories,
                      onChanged: (v) => setState(() => _selectedCategory = v!),
                    ),
                    const SizedBox(height: 20),

                    _label('AMOUNT'),
                    const SizedBox(height: 8),
                    _amountField(),
                    const SizedBox(height: 20),

                    _label('CURRENCY'),
                    const SizedBox(height: 8),
                    _DropdownField(
                      value: _selectedCurrency,
                      items: _currencies,
                      onChanged: (v) => setState(() => _selectedCurrency = v!),
                    ),
                    const SizedBox(height: 20),

                    _label('PAYMENT METHOD'),
                    const SizedBox(height: 8),
                    _DropdownField(
                      value: _selectedPayment,
                      items: _paymentMethods,
                      onChanged: (v) => setState(() => _selectedPayment = v!),
                    ),
                    const SizedBox(height: 20),

                    _label('ATTACH RECEIPT'),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppTheme.card,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.divider),
                          image: _receiptImage != null
                              ? DecorationImage(image: FileImage(_receiptImage!), fit: BoxFit.cover)
                              : null,
                        ),
                        child: _receiptImage == null
                            ? const Icon(Icons.add_a_photo_rounded, color: AppTheme.textHint, size: 30)
                            : null,
                      ),
                    ),

                    const SizedBox(height: 40),
                    _saveButton(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const NyxBottomNav(currentIndex: 2),
    );
  }

  Widget _label(String text) => Text(text, style: GoogleFonts.poppins(color: AppTheme.textHint, fontSize: 11, fontWeight: FontWeight.w700));

  Widget _dateTile() => GestureDetector(
    onTap: () => _selectDate(context),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
              style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
          const Icon(Icons.calendar_month_rounded, color: AppTheme.accent),
        ],
      ),
    ),
  );

  Widget _amountField() => TextField(
    controller: _amountCtrl,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
      filled: true, fillColor: AppTheme.inputBg,
      prefixText: 'RM ', prefixStyle: const TextStyle(color: AppTheme.accent),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    ),
  );

  Widget _saveButton() => SizedBox(
    width: double.infinity, height: 56,
    child: ElevatedButton(
      onPressed: _saveExpense,
      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.purple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      child: Text('Save Expense', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
    ),
  );
}

class _DropdownField extends StatelessWidget {
  final String value; final List<String> items; final ValueChanged<String?> onChanged;
  const _DropdownField({required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: AppTheme.inputBg, borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value, isExpanded: true, dropdownColor: AppTheme.card,
          style: GoogleFonts.poppins(color: Colors.white),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}