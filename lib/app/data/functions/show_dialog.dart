import 'package:flow_kasir/app/modules/add_product/views/widgets/save_button.dart';
import 'package:flutter/material.dart';

class ShowDialog {
  static void showSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  static Future<String?> showAddCategorySheet(
    BuildContext context,
    Function() onSave,
    TextEditingController controller,
  ) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true, // 🔥 WAJIB biar ikut keyboard
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 32,
            right: 32,
            top: 32,
            bottom: MediaQuery.of(
              context,
            ).viewInsets.bottom, // 🔥 ngikut keyboard
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Add Category",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: 'Category',
                  border: Theme.of(context).inputDecorationTheme.border,
                  fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                  filled: true,
                  focusedBorder: Theme.of(
                    context,
                  ).inputDecorationTheme.focusedBorder,
                ),
              ),

              const SizedBox(height: 16),
              SaveButton(
                title: "Save Category",
                onSave: () {
                  onSave();
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }
}
