
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zybo_test/core/providers/bloc_providers.dart';
import 'package:zybo_test/core/services/navigation_service.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/auth/presentation/pages/login_page.dart';
import 'package:zybo_test/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:zybo_test/features/auth/presentation/pages/registration.dart';
import 'package:zybo_test/features/home/presentation/pages/home_page.dart';
import 'package:zybo_test/features/home/presentation/pages/wishlist_page.dart';
import 'package:zybo_test/features/profile/presentation/pages/profile_page.dart';
import 'package:zybo_test/features/splash/presentation/pages/splash_page.dart';
import 'package:zybo_test/injection/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);  // Force portrait only
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: AppBlocProviders.allProviders,
          child: MaterialApp(
            navigatorKey: NavigationService.navigatorKey,
            title: 'My New App',
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.primaryWhite,
              appBarTheme: const AppBarTheme(
                backgroundColor: AppColors.primaryWhite,
                elevation: 0,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryButtonColor,
                  foregroundColor: AppColors.primaryWhite,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15.5),
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                hintStyle: TextStyle(
                  color: AppColors.hintTextColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.textUnderLineColor,
                    width: 1.5.sp,
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: AppColors.textUnderLineColor,
                    width: 2.sp,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
              visualDensity: VisualDensity.adaptivePlatformDensity,
            ),
            debugShowCheckedModeBanner: false,
            home: MultiBlocProvider(
              providers: AppBlocProviders.allProviders,
              child: const SplashPage(),
            ),
            routes: {
              '/home': (_) => const  HomePage(),
              '/login': (_) => const LoginPage(),
              // '/login': (_) => const HomePage(),
              '/otpVerification': (context) {
                final args =
                    ModalRoute.of(context)!.settings.arguments
                        as Map<String, String>;
                return OtpVerificationPage(
                  phoneNumber: args['phoneNumber']!,
                  otp: args['otp']!,
                );
              },
              '/registration': (context) {
                final args =
                    ModalRoute.of(context)!.settings.arguments
                        as Map<String, String>;
                return RegistrationPage(phoneNumber: args['phoneNumber']!);
              },

              '/wishlist': (_) => const WishlistPage(),
              '/profile': (_) => const ProfilePage(),
            },
          ),
        );
      },
    );
  }
}