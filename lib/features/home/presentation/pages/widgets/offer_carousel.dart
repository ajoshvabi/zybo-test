import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/home/domain/entities/banner.dart'
    as entity_banner;

class OfferCarousel extends StatefulWidget {
  final List<entity_banner.Banner> banners;
  const OfferCarousel({super.key, required this.banners});

  @override
  State<OfferCarousel> createState() => _OfferCarouselState();
}

class _OfferCarouselState extends State<OfferCarousel> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          removeLeft: true,
          removeRight: true,
          child: CarouselSlider(
            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 1.0,
              enlargeCenterPage: false,
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
            ),
            items: widget.banners.map((banner) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8.0.r),
                child: Image.network(
                  banner.image,
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 8.w,vertical: 5.h),
                      width: double.infinity,
                      height: 120,
                      decoration: BoxDecoration(
                        color: AppColors.grayColor,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error,
                              size: 32.sp,
                              color: AppColors.primaryBlack,
                            ),
                            Gap(10.h),
                            Text(
                              'Image not found',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.primaryBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
        DotsIndicator(
          dotsCount: widget.banners.length,
          position: currentIndex.toDouble(),
          decorator: DotsDecorator(
            size: Size.square(8.0.r),
            color: AppColors.bannerInActiveIconColor,
            activeSize: Size(15.0.w, 6.0.h),
            activeColor: AppColors.bannerActiveIconColor,
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
            spacing: EdgeInsets.symmetric(horizontal: 2.w),
          ),
        ),
      ],
    );
  }
}
