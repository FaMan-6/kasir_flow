import 'package:flow_kasir/app/data/services/auth_services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LoginController extends GetxController with StateMixin {
  //TODO: Implement LoginController

  final service = Get.find<AuthServices>();
  final formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    change(null, status: RxStatus.success());
  }

  Future<void> login(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    change(null, status: RxStatus.loading());
    try {
      final response = await service.login(
        emailController.text.trim(),
        passController.text.trim(),
        context,
      );
      if (response) {
        print('login success');
        change(null, status: RxStatus.success());
        Get.offNamed('/main');
      }
    } catch (e) {
      print('login controller error: $e');
      change(null, status: RxStatus.error(e.toString()));
    } finally {
      change(null, status: RxStatus.success());
    }
  }
}
