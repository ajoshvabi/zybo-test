import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:zybo_test/core/utils/app_colors.dart';
import 'package:zybo_test/features/home/domain/entities/product.dart'
    as entity_product;
import 'package:zybo_test/features/home/presentation/bloc/home_bloc.dart';

class ProductCard extends StatelessWidget {
  final entity_product.Product product;
  const ProductCard({required this.product, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: product.featuredImage,
                      height: 130.h,
                      width: 163.w,
                      fit: BoxFit.fitHeight,
                      errorWidget: (context, url, error) {
                        return Container(
                          width: 163.w,
                          height: 130.h,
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
                  ),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: InkWell(
                    onTap: () {
                      log("add/remove ${product.id}");
                      // Dispatch the AddRemoveWishlist event
                      context.read<HomeBloc>().add(
                        AddRemoveWishlist(productId: product.id),
                      );
                    },
                    child: Icon(
                      product.inWishlist
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: AppColors.activeHeartColor,
                      size: 22.sp,
                    ),
                  ),
                ),
              ],
            ),
            Gap(8.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '₹${product.mrp.toInt()}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.oldPriceColor,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: AppColors.oldPriceColor,
                          decorationThickness: 3.sp,
                        ),
                      ),
                      Gap(7.w),
                      Text(
                        '₹${product.salePrice.toInt()}',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryButtonColor,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 16),
                          Text(
                            product.avgRating.toString(),
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    maxLines: 1,
                    product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
