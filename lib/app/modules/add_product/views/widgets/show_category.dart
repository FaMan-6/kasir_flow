import 'package:flow_kasir/app/data/functions/show_dialog.dart';
import 'package:flow_kasir/app/data/models/category_model.dart';
import 'package:flutter/material.dart';

class ShowCategory {
  static Future<CategoryModel?> show(
    BuildContext context, {
    required List<CategoryModel> categories,
    String? selected,
    required Function() onSave,
    required TextEditingController controller,
  }) {
    return showDialog<CategoryModel?>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Pilih Kategori",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: categories.isNotEmpty ? categories.length : 1,
                      itemBuilder: (context, index) {
                        if (categories.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context, '');
                                    ShowDialog.showAddCategorySheet(
                                      context,
                                      onSave,
                                      controller,
                                    );
                                  },
                                  child: Text(
                                    "Add Category First",
                                    style: TextStyle(
                                      color: Colors.blueAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        final cat = categories[index];
                        return ListTile(
                          title: Text(cat.name),
                          onTap: () {
                            Navigator.pop(context, cat);
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
