import 'package:flow_kasir/app/routes/app_pages.dart';
import 'package:flow_kasir/app/views/views/detail_transaction_view.dart';
import 'package:flow_kasir/app/views/widgets/transaction_history_card.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/stats_controller.dart';

class StatsView extends GetView<StatsController> {
  const StatsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Transaction',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.store),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Obx(() {
          return RefreshIndicator(
            onRefresh: () => controller.getData.refresh(),
            child: ListView.builder(
              itemCount: controller.trscData.length,
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final historyData = controller.trscData[index];

                if (controller.trscData.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () async {
                      await controller.getData.getDetailTransaction(
                        historyData.transactionId,
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TransactionDetailView(),
                        ),
                      );
                    },

                    child: TransactionHistoryCard(
                      harga: controller.formatter.formatRupiah(
                        historyData.totalPrice,
                      ),
                      namaProduct: historyData.transactionCode,
                      tanggal: controller.dateHelper.dateFormatter(
                        historyData.createdAt,
                      ),
                      waktu: controller.dateHelper.timeFormatter(
                        historyData.createdAt,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
