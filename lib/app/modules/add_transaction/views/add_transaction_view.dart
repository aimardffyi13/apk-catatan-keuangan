import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/add_transaction_controller.dart';

class AddTransactionView extends GetView<AddTransactionController> {
  const AddTransactionView({super.key});

  static const _primary = Color(0xFF2F6FED);
  static const _bg = Color(0xFFF7F8FA);
  static const _textMuted = Color(0xFF8A8F98);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: const Text(
          'Tambah Transaksi',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black87,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header icon, minimal, no heavy card wrapper
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                Icons.add_card_rounded,
                color: _primary,
                size: 32,
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Detail Transaksi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Isi informasi transaksi kamu di bawah ini',
              style: TextStyle(fontSize: 13, color: _textMuted),
            ),
            const SizedBox(height: 24),

            _fieldLabel('Nama Transaksi'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: controller.titleController,
              hint: 'Contoh: Beli makan',
              icon: Icons.note_alt_outlined,
            ),
            const SizedBox(height: 20),

            _fieldLabel('Nominal'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: controller.amountController,
              hint: 'Contoh: 18000',
              icon: Icons.payments_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            _fieldLabel('Jenis Transaksi'),
            const SizedBox(height: 8),
            Obx(() => _buildTypeSelector()),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: controller.saveTransaction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Simpan Transaksi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: _textMuted, fontSize: 14),
          prefixIcon: Icon(icon, size: 20, color: _textMuted),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: _primary, width: 1.4),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    final isPemasukan = controller.selectedType.value == 'Pemasukan';

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _typeOption(
              label: 'Pemasukan',
              icon: Icons.arrow_downward_rounded,
              selected: isPemasukan,
              color: const Color(0xFF16A34A),
              onTap: () => controller.changeType('Pemasukan'),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _typeOption(
              label: 'Pengeluaran',
              icon: Icons.arrow_upward_rounded,
              selected: !isPemasukan,
              color: const Color(0xFFDC2626),
              onTap: () => controller.changeType('Pengeluaran'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeOption({
    required String label,
    required IconData icon,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 40,
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? color : _textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selected ? color : _textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}