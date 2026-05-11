import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/data/functions/date_helper.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/modules/main/controllers/main_controller.dart';
import 'package:flow_kasir/app/views/widgets/transaction_history_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionListHome extends StatelessWidget {
  const TransactionListHome({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Get.find<GetDataController>();
    final mainController = Get.find<MainController>();
    final dateHelper = DateHelper();
    final formatter = CustomFormatter();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Sales',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () => mainController.changeTab(3),
              child: Text(
                'View all',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          itemCount: data.transactionHistory.isEmpty
              ? data.transactionHistory.length
              : 5,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final historyData = data.transactionHistory[index];

            if (data.transactionHistory.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionHistoryCard(
                harga: formatter.formatRupiah(historyData.totalPrice),
                namaProduct: historyData.transactionCode,
                tanggal: dateHelper.dateFormatter(historyData.createdAt),
                waktu: dateHelper.timeFormatter(historyData.createdAt),
              ),
            );
          },
        ),
      ],
    );
  }
}
