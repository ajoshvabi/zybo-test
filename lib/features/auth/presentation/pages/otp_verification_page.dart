// lib/features/auth/presentation/pages/otp_verification_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';
import 'package:zybo_test/core/services/navigation_service.dart';
import 'package:zybo_test/core/utils/app_colors.dart';

class OtpVerificationPage extends StatefulWidget {
  final String phoneNumber;
  final String otp;

  const OtpVerificationPage({
    super.key,
    required this.phoneNumber,
    required this.otp,
  });

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final defaultPinTheme = PinTheme(
    width: 75.w,
    height: 58.h,
    textStyle: TextStyle(
      fontSize: 28.sp,
      color: Colors.black,
      fontWeight: FontWeight.bold,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: Color(0xFFEEEEEE)),
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
    ),
  );
  String enteredOtp = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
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
                "OTP VERIFICATION",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              Gap(16.h),

              Row(
                children: [
                  Text(
                    "Enter the OTP sent to - ",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.fadeTextColor,
                    ),
                  ),
                  Text(
                    "+91-${widget.phoneNumber}",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              Gap(30.h),

              RichText(
                text: TextSpan(
                  text: "OTP is ",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: widget.otp,
                      style: TextStyle(
                        color: AppColors.primaryButtonColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),

              Center(
                child: Pinput(
                  length: 4,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      border: Border.all(
                        color: AppColors.primaryButtonColor,
                        width: 2,
                      ),
                    ),
                  ),
                  separatorBuilder: (index) => SizedBox(width: 18.w),
                  onCompleted: (pin) {
                    enteredOtp = pin;
                  },
                ),
              ),
              Gap(20.h),

              Center(
                child: Text(
                  "00:120 Sec",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.fadeTextColor,
                  ),
                ),
              ),
              Gap(12.h),

              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Don’t receive code ?",
                      style: TextStyle(
                        color: AppColors.fadeTextColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 4),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "Re-send",
                        style: TextStyle(
                          color: AppColors.greenResend,
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Gap(25.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (enteredOtp.length == 4) {
                          // OTP entered, navigate
                          NavigationService.navigatorKey.currentState
                              ?.pushNamed(
                                '/registration',
                                arguments: {'phoneNumber': widget.phoneNumber},
                              );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Please enter the 4-digit OTP'),
                            ),
                          );
                        }
                      },
                      child: Text('Submit', style: TextStyle(fontSize: 16.sp)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
