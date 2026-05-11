import 'package:flow_kasir/app/data/functions/validator.dart';
import 'package:flutter/material.dart';

final validator = ValidatorFunctions();

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  const EmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [SizedBox(width: 4), Text('Email')]),
        SizedBox(height: 8),
        TextFormField(
          keyboardType: TextInputType.emailAddress,
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Email',
            prefixIcon: Icon(Icons.email_outlined),
          ),
          validator: (value) => validator.emailValidator(value),
        ),
      ],
    );
  }
}

class PassField extends StatefulWidget {
  final TextEditingController controller;
  const PassField({super.key, required this.controller});

  @override
  State<PassField> createState() => _PassFieldState();
}

class _PassFieldState extends State<PassField> {
  bool isNotVisible = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Password'),
              Text(
                'Forgot?',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: isNotVisible,
          decoration: InputDecoration(
            hintText: 'Password',

            prefixIcon: Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              icon: Icon(
                isNotVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: () {
                setState(() {
                  isNotVisible = !isNotVisible;
                });
              },
            ),
          ),
          validator: (value) => validator.passwordValidator(value),
        ),
      ],
    );
  }
}
