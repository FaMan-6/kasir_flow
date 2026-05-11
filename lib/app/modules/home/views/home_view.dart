import 'package:flow_kasir/app/modules/home/views/widgets/income_card.dart';
import 'package:flow_kasir/app/modules/home/views/widgets/income_chart.dart';
import 'package:flow_kasir/app/modules/home/views/widgets/menu_card.dart';
import 'package:flow_kasir/app/modules/home/views/widgets/transaction_card.dart';
import 'package:flow_kasir/app/modules/home/views/widgets/transaction_list_home.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dashboard', style: Theme.of(context).textTheme.headlineLarge),
            Obx(
              () => Text(controller.date.value, style: TextStyle(fontSize: 12)),
            ),
          ],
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
      body: RefreshIndicator(
        onRefresh: () => controller.getData.refresh(),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            IncomeCard(),
            SizedBox(height: 24),
            TransactionCard(),
            SizedBox(height: 24),
            MenuDashboardCard(),
            SizedBox(height: 32),
            SalesAnalyticsCard(),
            SizedBox(height: 32),
            TransactionListHome(),
          ],
        ),
      ),
    );
  }
}
