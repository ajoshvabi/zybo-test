import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
import 'package:gap/gap.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/auth/presentation/controller/login_controller.dart';

import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final LoginController controller;

  @override
  void initState() {
    super.initState();
    controller = LoginController();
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
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          return SafeArea(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(93.h),
                      Text(
                        "Login",
                        style: TextStyle(
                          color: AppColors.primaryBlack,
                          fontSize: 35.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "Let’s Connect with Lorem Ipsum..!",
                        style: TextStyle(
                          color: AppColors.fadeTextColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Gap(40.h),
                      Row(
                        children: [
                          SizedBox(
                            width: 45.w,
                            child: TextField(
                              readOnly: true,
                              controller: TextEditingController(text: "+91"),
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'Enter Phone',
                              ),
                            ),
                          ),
                          Gap(8.w),
                          Expanded(
                            flex: 4,
                            child: TextField(
                              controller: controller.phoneNumberCtrl,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'Enter Phone',
                              ),
                            ),
                          ),
                        ],
                      ),

                      Gap(27.h.h),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  controller.onLoginPressed(context, isLoading),
                              child: Text(
                                'Continue',
                                style: TextStyle(fontSize: 16.sp),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(27.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: TextStyle(
                                  color: AppColors.primaryBlack,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w300,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'By Continuing you accepting the ',
                                  ),
                                  TextSpan(
                                    text: 'Terms of Use',
                                    style: TextStyle(
                                      color: Colors.black,

                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextSpan(text: ' &\n'),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(
                                      color: Colors.black,
                                      decoration: TextDecoration.underline,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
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
