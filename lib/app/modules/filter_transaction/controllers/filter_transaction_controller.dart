import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../../../data/models/transaction_model.dart';

class FilterTransactionController extends GetxController {
  final homeController = Get.find<HomeController>();

  RxList<TransactionModel> result = <TransactionModel>[].obs;

  RxInt totalIncome = 0.obs;
  RxInt totalExpense = 0.obs;
  RxInt balance = 0.obs;

  void _calculateSummary() {
    totalIncome.value = result
        .where((e) => e.type == 'Pemasukan')
        .fold(0, (a, b) => a + b.amount);

    totalExpense.value = result
        .where((e) => e.type == 'Pengeluaran')
        .fold(0, (a, b) => a + b.amount);

    balance.value = totalIncome.value - totalExpense.value;
  }

  void _setResult(List<TransactionModel> data) {
    result.value = data;
    _calculateSummary();
  }

  // ================= FILTER =================

  void filterToday() {
    final now = DateTime.now();

    _setResult(homeController.transactions.where((e) {
      return e.date.year == now.year &&
          e.date.month == now.month &&
          e.date.day == now.day;
    }).toList());
  }

  void filterYesterday() {
    final y = DateTime.now().subtract(const Duration(days: 1));

    _setResult(homeController.transactions.where((e) {
      return e.date.year == y.year &&
          e.date.month == y.month &&
          e.date.day == y.day;
    }).toList());
  }

  void filterByDate(DateTime selected) {
    _setResult(homeController.transactions.where((e) {
      return e.date.year == selected.year &&
          e.date.month == selected.month &&
          e.date.day == selected.day;
    }).toList());
  }

  void filterByMonthOnly(int month) {
    _setResult(homeController.transactions.where((e) {
      return e.date.month == month;
    }).toList());
  }
}