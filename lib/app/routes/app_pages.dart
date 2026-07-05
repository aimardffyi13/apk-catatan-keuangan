import 'package:get/get.dart';

import '../modules/home/views/home_view.dart';
import '../modules/home/bindings/home_binding.dart';

import '../modules/add_transaction/views/add_transaction_view.dart';
import '../modules/add_transaction/bindings/add_transaction_binding.dart';

import '../modules/edit_transaction/views/edit_transaction_view.dart';
import '../modules/edit_transaction/bindings/edit_transaction_binding.dart';

import '../modules/report/views/report_view.dart';
import '../modules/report/bindings/report_binding.dart';

import '../modules/filter_transaction/views/filter_transaction_view.dart';
import '../modules/filter_transaction/bindings/filter_transaction_binding.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.addTransaction,
      page: () => const AddTransactionView(),
      binding: AddTransactionBinding(),
    ),
    GetPage(
      name: AppRoutes.editTransaction,
      page: () => const EditTransactionView(),
      binding: EditTransactionBinding(),
    ),
    GetPage(
      name: AppRoutes.report,
      page: () => const ReportView(),
      binding: ReportBinding(),
    ),
    GetPage(
  name: AppRoutes.filterTransaction,
  page: () => const FilterTransactionView(),
  binding: FilterTransactionBinding(),
),
  ];
}