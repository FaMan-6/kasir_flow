import 'package:flow_kasir/app/data/assets/logos/logo_init.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return IndexedStack(
          index: controller.currentIndex.value,
          children: controller.pages,
        );
      }),
      bottomNavigationBar: Obx(() {
        return BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          selectedItemColor: Theme.of(context).colorScheme.primary,
          showUnselectedLabels: true,
          unselectedItemColor: Theme.of(context).colorScheme.onSurface,
          unselectedLabelStyle: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(LogoInit.unselectedDashboard),
              activeIcon: SvgPicture.asset(LogoInit.selectedDashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(LogoInit.unselectedBills),
              activeIcon: SvgPicture.asset(LogoInit.selectedBills),
              label: 'Bills',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(LogoInit.unselectedMenu),
              activeIcon: SvgPicture.asset(LogoInit.selectedMenu),
              label: 'Menu',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(LogoInit.unselectedStats),
              activeIcon: SvgPicture.asset(LogoInit.selectedStats),
              label: 'Report',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(LogoInit.unselectedProfile),
              activeIcon: SvgPicture.asset(LogoInit.selectedProfile),
              label: 'Profile',
            ),
          ],
        );
      }),
    );
  }
}
