// lib/features/auth/presentation/pages/registration.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zybo_test/features/auth/presentation/controller/registration_controller.dart';

class RegistrationPage extends StatefulWidget {
  final String phoneNumber;
  const RegistrationPage({super.key, required this.phoneNumber});

  @override
  State<RegistrationPage> createState() => _RegistrationPagePageState();
}

class _RegistrationPagePageState extends State<RegistrationPage> {
  late final RegistrationController controller;

  @override
  void initState() {
    super.initState();
    controller = RegistrationController(phoneNumber: widget.phoneNumber);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget _buildLoadingOverlay() {
    return const DecoratedBox(
      decoration: BoxDecoration(color: Colors.black38),
      child: Center(child: CircularProgressIndicator()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state is AuthAuthenticated) {
            // Optionally show a success message before navigating
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Registration successful!'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          return SafeArea(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 20.w, top: 25.h, right: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                            child: Container(
                              width: 45.r,
                              height: 46.r,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(7.r),
                                boxShadow: [
                                  BoxShadow(color: Colors.black12, blurRadius: 6.r),
                                ],
                              ),
                              child: Icon(
                                Icons.arrow_back,
                                size: 20.sp,
                                color: AppColors.appBarIconColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(40.h),
                      Text(
                        "Register",
                        style: TextStyle(fontSize: 35.sp, fontWeight: FontWeight.w700),
                      ),
                      Gap(20.h),
                      TextField(
                        controller: controller.fullNameCtrl,
                        decoration: InputDecoration(hintText: 'Enter Full Name'),
                      ),
                      Gap(10.h),
                      Text(
                        "Phone Number: +91-${widget.phoneNumber}",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                      Gap(27.h),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => controller.onSubmitPressed(context, isLoading),
                              child: Text('Submit', style: TextStyle(fontSize: 16.sp)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isLoading) Positioned.fill(child: _buildLoadingOverlay()),
              ],
            ),
          );
        },
      ),
    );
  }
}
