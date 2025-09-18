import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';

class RegistrationController {
  final TextEditingController fullNameCtrl = TextEditingController();
  final String phoneNumber;

  RegistrationController({required this.phoneNumber});

  void dispose() {
    fullNameCtrl.dispose();
  }

  void onSubmitPressed(BuildContext context, bool isLoading) {
    if (isLoading) return;

    final firstName = fullNameCtrl.text.trim();

    if (firstName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name')),
      );
      return;
    }

    context.read<AuthBloc>().add(
      RegisterRequested(phoneNumber: phoneNumber, firstName: firstName),
    );
  }
}
