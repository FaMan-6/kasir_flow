import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/data/functions/date_helper.dart';
import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/views/widgets/detail_transaction_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionDetailView extends StatelessWidget {
  const TransactionDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GetDataController>();
    final dateHelper = DateHelper();
    final formatter = CustomFormatter();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0,
        centerTitle: false,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios),
        ),

        title: Text(
          'Transaction Detail',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.snackbar(
                      'Coming soon',
                      'This Feature is comming soon...',
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    elevation: 8,
                    shadowColor: Colors.blue.withOpacity(0.3),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  icon: const Icon(Icons.print_outlined, color: Colors.white),

                  label: const Text(
                    'Print Receipt',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 60,

                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.snackbar(
                      'Coming soon',
                      'This Feature is comming soon...',
                    );
                  },

                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.blue.shade200, width: 2),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  icon: Icon(Icons.share_outlined, color: Colors.blue[700]),

                  label: Text(
                    'Share Receipt',
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Obx(() {
          final singleData = controller.transactionDetail.value[0];
          int subtotal = formatter.calculateSubtotalProducts(
            controller.transactionDetail.value,
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 12),

              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Icon(
                        Icons.check_circle,
                        color: Colors.green[700],
                        size: 20,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        'Transaction Success',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Center(
                child: Column(
                  children: [
                    Text(
                      singleData.transactionCode,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      dateHelper.transactionDateFormatter(singleData.createdAt),
                      style: TextStyle(color: Colors.grey[600], fontSize: 18),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  children: [
                    _buildPriceRow(
                      title: 'Subtotal',
                      value: 'Rp ${formatter.formatRupiahCurrency(subtotal)}',
                    ),

                    const SizedBox(height: 16),

                    _buildPriceRow(
                      title: 'Service Charge (5%)',
                      value:
                          'Rp ${formatter.formatRupiahCurrency(subtotal * 0.05)}',
                    ),

                    const SizedBox(height: 16),

                    _buildPriceRow(
                      title: 'Tax (11%)',
                      value:
                          'Rp ${formatter.formatRupiahCurrency(subtotal * 0.11)}',
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(),
                    ),

                    _buildPriceRow(
                      title: 'Total',
                      value:
                          'Rp ${formatter.formatRupiahCurrency(singleData.totalPrice)}',
                      isTotal: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue.shade50,
                      ),

                      child: Icon(
                        singleData.paymentMethod == 'Cash'
                            ? Icons.wallet_outlined
                            : singleData.paymentMethod == 'Credit Card'
                            ? Icons.credit_card
                            : Icons.qr_code,
                        color: Colors.blue[700],
                      ),
                    ),

                    const SizedBox(width: 16),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          singleData.paymentMethod,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'PURCHASED ITEMS',
                style: TextStyle(
                  color: Colors.grey[500],
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.transactionDetail.value.length,
                itemBuilder: (context, index) {
                  final listData = controller.transactionDetail.value[index];
                  return DetailTransactionCard(data: listData);
                },
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildPriceRow({
    required String title,
    required String value,
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 22 : 18,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 34 : 18,
            fontWeight: FontWeight.bold,
            color: isTotal ? Colors.blue[700] : Colors.black,
          ),
        ),
      ],
    );
  }
}
