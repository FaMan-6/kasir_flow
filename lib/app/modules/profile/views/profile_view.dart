import 'package:flow_kasir/app/modules/profile/views/widgets/info_tile.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Store Profile',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: Color(0xFF2196F3)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile Circle
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFBBDEFB), width: 2),
              ),
            ),

            const SizedBox(height: 24),

            // Store Name
            const Text(
              'FlowKasir',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Business Information',
              style: TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),

            const SizedBox(height: 36),

            // Information Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Column(
                children: [
                  InfoTile(
                    icon: Icons.location_on_outlined,
                    title: 'ADDRESS',
                    value: 'Jl. Sudirman No. 42, Jakarta',
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  InfoTile(
                    icon: Icons.phone_outlined,
                    title: 'PHONE NUMBER',
                    value: '+62 21 555 0123',
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  InfoTile(
                    icon: Icons.email_outlined,
                    title: 'EMAIL ADDRESS',
                    value: 'hello@flowkasir.com',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                onPressed: () {
                  Get.snackbar(
                    'Coming soon',
                    'This Feature is comming soon...',
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF2196F3), width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Edit Store Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2196F3),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
