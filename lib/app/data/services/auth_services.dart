import 'package:flow_kasir/app/data/functions/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices {
  final supabase = Supabase.instance.client.auth;
  final ShowDialog customShowDialog = ShowDialog();

  Future<bool> login(
    String email,
    String password,
    BuildContext context,
  ) async {
    print('LOGIN SERVICE: email: $email, password: $password');
    try {
      await supabase.signInWithPassword(password: password, email: email);
      print('LOGIN SERIVCE: Login success');
      return true;
    } on AuthException catch (e) {
      if (e.message.contains('credentials')) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Email or Password is wrong'),
            duration: const Duration(seconds: 2),
          ),
        );
      }
      print('LOGIN SERVICE ERROR: $e');
      return false;
    }
  }
}
