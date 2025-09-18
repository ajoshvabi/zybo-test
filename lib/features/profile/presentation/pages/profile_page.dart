import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/profile/presentation/bloc/profile_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 2;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadUserProfile());
  }


  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  Future<void> _showLogoutConfirmation() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      await _logout();
    }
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
                  Gap(24.h),
                  Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      "Profile",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                  ),
                  Gap(30.h),
                  Expanded(
                    child: BlocConsumer<ProfileBloc, ProfileState>(
                      listener: (context, state) {
                        if (state is ProfileError) {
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
                        if (state is ProfileLoading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (state is ProfileLoaded) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildProfileInfoRow(
                                  icon: Icons.person,
                                  label: 'Name',
                                  value: state.userProfile.name,
                                ),
                                Gap(15.h),
                                _buildProfileInfoRow(
                                  icon: Icons.phone,
                                  label: 'Phone Number',
                                  value: state.userProfile.phoneNumber,
                                ),
                                Gap(30.h),
                                SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _showLogoutConfirmation,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    padding: EdgeInsets.symmetric(vertical: 15.h),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                  ),
                                  child: Text(
                                    'Logout',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryWhite,
                                    ),
                                  ),
                                ),
                              ),
                              ],
                            ),
                          );
                        } else if (state is ProfileError) {
                          return Center(child: Text('Error: ${state.message}'));
                        }
                        return const Center(child: Text('Load your profile!'));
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

  Widget _buildProfileInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
      
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.profileFadeTextColor,
              ),
            ),
            Gap(4.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryBlack,
              ),
            ),
          ],
        ),
      ],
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
            if (index == 1) {
              Navigator.of(context).pushNamed('/wishlist');
            }
          },
        ),
      ),
    );
  }
}
