import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';

class LoginController {
  final phoneNumberCtrl = TextEditingController(text: "12345678");


  void dispose() {
    phoneNumberCtrl.dispose();
  }

  void onLoginPressed(BuildContext context, bool isLoading) {
    if (isLoading) return;

    final phoneNumber = phoneNumberCtrl.text.trim();

    if (phoneNumber.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter Phone number')));
      return;
    }

    context.read<AuthBloc>().add(LoginRequested(phoneNumber: phoneNumber));
  }
}