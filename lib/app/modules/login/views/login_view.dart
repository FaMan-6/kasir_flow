import 'package:flow_kasir/app/data/assets/logos/logo_init.dart';
import 'package:flow_kasir/app/modules/login/views/widgets/auth_button.dart';
import 'package:flow_kasir/app/modules/login/views/widgets/login_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'FlowKasir',
          style: Theme.of(
            context,
          ).textTheme.headlineLarge!.copyWith(fontSize: 24),
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            children: [
              SvgPicture.asset(LogoInit.iconBlue, width: 100, height: 100),
              SizedBox(height: 16),
              Text(
                'The FlowKasir',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              Text(
                'Welcome back. Let\'s keep your business flowing.',
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EmailField(controller: controller.emailController),
                        SizedBox(height: 24),
                        PassField(controller: controller.passController),
                        SizedBox(height: 24),
                        GestureDetector(
                          onTap: () => controller.login(context),
                          child: AuthButton(),
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Don\'t have an account? ',
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            GestureDetector(
                              onTap: () => Get.offNamed('/signup'),
                              child: Text(
                                'Register Shop',
                                style: Theme.of(context).textTheme.labelMedium!
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          controller.obx(
            (state) => SizedBox(),
            onLoading: Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}
