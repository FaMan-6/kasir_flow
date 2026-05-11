import 'package:flow_kasir/app/data/functions/formatter.dart';
import 'package:flow_kasir/app/data/models/transaction_detail_model.dart';
import 'package:flutter/material.dart';

class DetailTransactionCard extends StatelessWidget {
  final TransactionDetailModel data;
  const DetailTransactionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final formatter = CustomFormatter();
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(child: const Icon(Icons.image_outlined)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.productName,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  data.productCategory,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: data.qty.toString(),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        TextSpan(
                          text: ' x ',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        TextSpan(
                          text: formatter.formatRupiahCurrency(
                            data.productPrice,
                          ),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
            const Spacer(),
            Text(
              formatter.formatRupiah(data.subtotal),
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
