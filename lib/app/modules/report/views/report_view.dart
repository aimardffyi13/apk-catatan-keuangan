import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/report_controller.dart';

class ReportView extends GetView<ReportController> {
  const ReportView({super.key});

  static const _primary = Color(0xFF2F6FED);
  static const _bg = Color(0xFFF7F8FA);
  static const _textMuted = Color(0xFF8A8F98);

  static const _income = Color(0xFF16A34A);
  static const _expense = Color(0xFFDC2626);
  static const _balance = Color(0xFF2F6FED);
  static const _count = Color(0xFF7C3AED);

  String rupiah(int value) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: const Text(
          'Laporan Keuangan',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black87,
      ),
      body: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= HEADER =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: _primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.insert_chart_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Ringkasan Keuangan Pribadi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Pantau pemasukan, pengeluaran, dan saldo akhir',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Ringkasan',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              reportCard(
                title: 'Total Pemasukan',
                value: rupiah(controller.totalIncome),
                icon: Icons.arrow_downward_rounded,
                color: _income,
              ),
              const SizedBox(height: 10),
              reportCard(
                title: 'Total Pengeluaran',
                value: rupiah(controller.totalExpense),
                icon: Icons.arrow_upward_rounded,
                color: _expense,
              ),
              const SizedBox(height: 10),
              reportCard(
                title: 'Saldo Akhir',
                value: rupiah(controller.balance),
                icon: Icons.account_balance_wallet_rounded,
                color: _balance,
              ),
              const SizedBox(height: 10),
              reportCard(
                title: 'Jumlah Transaksi',
                value: '${controller.totalTransaction} transaksi',
                icon: Icons.receipt_long_rounded,
                color: _count,
              ),

              const SizedBox(height: 24),

              // ================= EVALUATION NOTE =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Icon(
                            Icons.lightbulb_outline_rounded,
                            size: 17,
                            color: _primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Catatan Evaluasi',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      controller.evaluationText,
                      style: const TextStyle(
                        fontSize: 13.5,
                        height: 1.6,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget reportCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                color: _textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}