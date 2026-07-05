import 'package:get/get.dart';

import '../../home/controllers/home_controller.dart';

class ReportController extends GetxController {
  final homeController = Get.find<HomeController>();

  int get totalIncome {
    return homeController.totalIncome;
  }

  int get totalExpense {
    return homeController.totalExpense;
  }

  int get balance {
    return homeController.balance;
  }

  int get totalTransaction {
    return homeController.transactions.length;
  }

  String get evaluationText {
    if (totalTransaction == 0) {
      return 'Belum ada data transaksi :(. Tambahkan transaksi terlebih dahulu agar laporan dapat ditampilkan.';
    }

    if (totalExpense > totalIncome) {
      return 'Pengeluaran lebih besar dari pemasukan. Kamu perlu mengurangi pengeluaran harian, dan jangan lupa menabung ya :)';
    }

    if (totalIncome == totalExpense) {
      return 'Pemasukan dan pengeluaran seimbang. Keep it up !.';
    }

    return 'Pemasukan lebih besar dari pengeluaran. Sekali-sekali self rewardnya jangan lupa :).';
  }
}