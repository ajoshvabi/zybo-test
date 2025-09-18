import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:gap/gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/core/utils/asset_constants.dart';
import 'package:zybo_test/features/home/domain/entities/banner.dart'
    as entity_banner;
import 'package:zybo_test/features/home/domain/entities/product.dart'
    as entity_product;
import 'package:zybo_test/features/home/presentation/pages/widgets/offer_carousel.dart';
import 'package:zybo_test/features/home/presentation/pages/widgets/product_list.dart';
import '../bloc/home_bloc.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final TextEditingController _searchController =
      TextEditingController(); 

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadHomeData());
    _searchController.addListener(
      _onSearchTextChanged,
    );
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchTextChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchTextChanged() {
    if (_searchController.text.isEmpty &&
        (context.read<HomeBloc>().state is HomeLoaded &&
            (context.read<HomeBloc>().state as HomeLoaded).searchQuery !=
                null)) {
      context.read<HomeBloc>().add(ClearSearch());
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
                return const Center(child: CircularProgressIndicator());
              } else if (state is HomeLoaded) {
                final bool isSearching =
                    state.searchQuery != null && state.searchQuery!.isNotEmpty;
                final List<entity_banner.Banner> bannersToShow = isSearching
                    ? []
                    : state.banners;
                final List<entity_product.Product> productsToShow =
                    state.products;
      
                return Stack(
                  children: [
                    Column(
                      children: [
                        Gap(24.h),
                        _buildSearchBar(context),
                        Gap(5.h),
                        Expanded(
                          child: ListView(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            children: [
                              if (!isSearching)
                                Center(
                                  child: OfferCarousel(banners: bannersToShow),
                                ),
                              if (!isSearching) Gap(15.h),
                              Text(
                                isSearching
                                    ? "Search Results"
                                    : "Popular Product",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.headingColor,
                                ),
                              ),
                              Gap(8.h),
                              if (productsToShow.isEmpty && isSearching)
                                Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 50.h),
                                    child: Column(
                                      children: [
                                        Icon(
                                          Icons.search_off,
                                          size: 80.sp,
                                          color: AppColors.inActiveTabColor,
                                        ),
                                        Gap(20.h),
                                        Text(
                                          'Oops! No products found for "${state.searchQuery}"',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.fadeTextColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                ProductList(products: productsToShow),
                              Gap(130.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                    bottomNav(context),
                  ],
                );
              } else if (state is HomeError) {
                return Center(child: Text('Error: ${state.message}'));
              }
              return const Center(child: Text('Welcome to Home!'));
            },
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
            if (index == 1) {
              Navigator.of(context).pushNamed('/wishlist');
            }
              if (index == 2) { 
              Navigator.of(context).pushNamed('/profile');
            }
          },
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(64.r),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.grey),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.only(
                  top: 10.h,
                  bottom: 10.h,
                  left: 20.w,
                ),
                filled: false,
              ),
              style: const TextStyle(color: Colors.black),
              onSubmitted: (query) {
                // Trigger search on submit
                if (query.isNotEmpty) {
                  context.read<HomeBloc>().add(SearchProducts(query: query));
                } else {
                  context.read<HomeBloc>().add(ClearSearch());
                }
              },
            ),
          ),
          SizedBox(width: 10.w),
          SvgPicture.asset(AssetConstants.lineIcon),
          SizedBox(width: 12.w),
          GestureDetector(
            // Make search icon tappable
            onTap: () {
              final query = _searchController.text.trim();
              if (query.isNotEmpty) {
                context.read<HomeBloc>().add(SearchProducts(query: query));
              } else {
                context.read<HomeBloc>().add(ClearSearch());
              }
            },
            child: SvgPicture.asset(AssetConstants.searchIcon),
          ),
          SizedBox(width: 20.w),
        ],
      ),
    );
  }
}
