// lib/features/home/presentation/pages/wishlist_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/home/presentation/bloc/home_bloc.dart';
import 'package:zybo_test/features/home/presentation/pages/widgets/product_list.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadWishlistProducts());
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool exitApp = false;
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            title: Text('Exit App?'),
            content: Text('Do you want to exit the app?'),
            actions: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          AppColors.primaryWhite,
                        ),
                        foregroundColor: MaterialStateProperty.all(
                          AppColors.primaryBlack,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop(false); 
                      },
                      child: Text('No'),
                    ),
                  ),
                  Gap(15.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        exitApp = true;
                         SystemNavigator.pop();
                      },
                      child: Text('Yes'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
        return exitApp;
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
             
                  Expanded(
                    child: BlocConsumer<HomeBloc, HomeState>(
                      listener: (context, state) {
                        if (state is HomeError) {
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
                        if (state is HomeLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is WishlistLoaded) {
                          if (state.wishlistProducts.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.favorite_border,
                                    size: 80.sp,
                                    color: AppColors.inActiveTabColor,
                                  ),
                                  Gap(20.h),
                                  Text(
                                    'Your wishlist is empty!',
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.fadeTextColor,
                                    ),
                                  ),
                                  Gap(10.h),
                                  Text(
                                    'Add some products to your wishlist to see them here.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.fadeTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                          return ListView(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            children: [
                              Text(
                                "Wishlist",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primaryBlack,
                                ),
                              ),
                              Gap(20.h),
                              ProductList(products: state.wishlistProducts),
                              Gap(130.h),
                            ],
                          );
                        } else if (state is HomeError) {
                          return Center(child: Text('Error: ${state.message}'));
                        }
                        return const Center(child: Text('Load your wishlist!'));
                      },
                    ),
                  ),
                ],
              ),
              bottomNav(context),
            ],
          ),
        ),
      ),
    );
  }

  Positioned bottomNav(BuildContext context) {
    return Positioned(
      bottom: 20.h,
      left: 18.w,
      right: 18.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.primaryWhite,
          borderRadius: BorderRadius.circular(74.r),
        ),
        child: GNav(
          backgroundColor: Colors.transparent,
          color: AppColors.inActiveTabColor,
          activeColor: AppColors.primaryWhite,
          tabBackgroundColor: AppColors.primaryButtonColor,
          gap: 8.w,
          padding: EdgeInsets.all(16.r),
          duration: const Duration(milliseconds: 200),
          iconSize: 25.sp,
          tabs: const [
            GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.favorite_border, text: 'Wishlist'),
            GButton(icon: Icons.person_outline_rounded, text: 'Profile'),
          ],
          selectedIndex: _selectedIndex,
          onTabChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
            if (index == 0) {
              Navigator.of(context).pushNamed('/home');
            }
              if (index == 2) { 
              Navigator.of(context).pushNamed('/profile');
            }
          },
        ),
      ),
    );
  }
}
