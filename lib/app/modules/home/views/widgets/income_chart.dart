import 'dart:math';

import 'package:flow_kasir/app/controllers/get_data_controller.dart';
import 'package:flow_kasir/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SalesAnalyticsCard extends StatelessWidget {
  SalesAnalyticsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final getDataController = Get.find<GetDataController>();
    final homeController = Get.find<HomeController>();
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sales Analytics',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
              ),

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      'Daily',
                      style: TextStyle(color: Colors.grey[900]),
                    ),
                  ),
                  // SizedBox(width: 8),
                  // Container(
                  //   padding: const EdgeInsets.symmetric(
                  //     horizontal: 16,
                  //     vertical: 6,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     color: Colors.grey.withOpacity(0.2),
                  //     borderRadius: BorderRadius.circular(30),
                  //   ),
                  //   child: Text(
                  //     'Weekly',
                  //     style: TextStyle(color: Colors.grey[900]),
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Obx(() {
              if (getDataController.chartData.isEmpty) {
                return const SizedBox(
                  height: 320,
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              return SizedBox(
                height: 320,

                child: Stack(
                  children: [
                    ListView.builder(
                      controller: getDataController.salesScrollC,

                      scrollDirection: Axis.horizontal,

                      itemCount: getDataController.chartData.length,

                      itemBuilder: (context, index) {
                        final isSelected =
                            index == homeController.selectedIndex.value;

                        final normalizedHeight = max(
                          25,

                          (homeController.sales[index] /
                                  homeController.maxValue) *
                              homeController.maxBarHeight,
                        );

                        return GestureDetector(
                          onTap: () {
                            homeController.selectedIndex.value = index;
                          },

                          child: SizedBox(
                            width: 50,

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,

                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),

                                  height: normalizedHeight.toDouble(),

                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(
                                            context,
                                          ).colorScheme.secondary,

                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(20),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  homeController.days[index],

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,

                                    fontSize: 12,

                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    Positioned(
                      top: 0,
                      left: 0,

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          'Rp ${homeController.customFormatter.formatRupiahCurrency(homeController.sales[homeController.selectedIndex.value])}',

                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
