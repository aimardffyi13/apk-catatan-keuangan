import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/transaction_model.dart';
import '../../home/controllers/home_controller.dart';

class AddTransactionController extends GetxController {
  final homeController = Get.find<HomeController>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  RxString selectedType = 'Pengeluaran'.obs;

  void changeType(String value) {
    selectedType.value = value;
  }

  void saveTransaction() {
    if (titleController.text.isEmpty ||
        amountController.text.isEmpty) {
      Get.snackbar(
        'Data Belum Lengkap',
        'Semua kolom wajib diisi.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final amount = int.tryParse(amountController.text);

    if (amount == null || amount <= 0) {
      Get.snackbar(
        'Nominal Tidak Valid',
        'Masukkan nominal dengan angka yang benar.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    homeController.addTransaction(
      TransactionModel(
        title: titleController.text,
        amount: amount,
        type: selectedType.value,
        date: DateTime.now(),
      ),
    );

    Get.back();

    Get.snackbar(
      'Berhasil',
      'Transaksi berhasil ditambahkan.',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    super.onClose();
  }
}