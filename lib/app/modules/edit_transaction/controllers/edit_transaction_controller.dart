import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/transaction_model.dart';
import '../../home/controllers/home_controller.dart';

class EditTransactionController extends GetxController {
  final homeController = Get.find<HomeController>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  RxString selectedType = 'Pengeluaran'.obs;

  TransactionModel? oldData;

  @override
  void onInit() {
    super.onInit();

    final data = Get.arguments;

    if (data == null) {
      Get.back();
      return;
    }

    oldData = data;

    titleController.text = oldData!.title;
    amountController.text = oldData!.amount.toString();
    selectedType.value = oldData!.type;
  }

  void changeType(String value) {
    selectedType.value = value;
  }

  void updateTransaction() {
    final amount = int.tryParse(amountController.text);

    if (amount == null || amount <= 0) return;

    homeController.updateTransaction(
      oldData!,
      TransactionModel(
        title: titleController.text,
        amount: amount,
        type: selectedType.value,
        date: oldData!.date,
      ),
    );

    Get.back();
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    super.onClose();
  }
}