import 'package:ecommerce_fixed/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:ecommerce_fixed/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:ecommerce_fixed/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce_fixed/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:ecommerce_fixed/common/widgets/texts/section_heading.dart';
import 'package:ecommerce_fixed/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce_fixed/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:ecommerce_fixed/features/shop/screens/home/widgets/home_categories.dart';
import 'package:ecommerce_fixed/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:ecommerce_fixed/utils/constants/image_strings.dart';
import 'package:ecommerce_fixed/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            const AppPrimaryHeaderContainer(
              child: Column(
                children: [
                  // -- Appbar
                  MyHomeAppBar(),
                  SizedBox(height: AppSizes.spaceBtwSections),

                  // -- Searchbar
                  AppSearchContainer(text: 'Search in Store'),
                  SizedBox(height: AppSizes.spaceBtwSections),

                  // -- Categories
                  Padding(
                    padding: EdgeInsets.only(left: AppSizes.defaultSpace),
                    child: Column(
                      children: [
                        // -- Heading
                        AppSectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        SizedBox(height: AppSizes.spaceBtwItems),

                        // --Scroll Categories
                        AppHomeCategories(),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSizes.spaceBtwSections),
                ],
              ),
            ),

            // --body
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.fontSizeLg,
                  vertical: AppSizes.dividerHeight),
              child: Column(
                children: [
                  // -- Promo Slider
                  const AppPromoSlider(
                    banners: [
                      AppImages.promoBanner,
                      AppImages.promoBanner1,
                      AppImages.promoBanner2,
                      AppImages.promoBanner4,
                      AppImages.promoBanner5,
                    ],
                  ),
                  const SizedBox(height: AppSizes.spaceBtwSections),

                  // -- Heading
                  AppSectionHeading(
                      title: 'Popular Products', onPressed: () => Get.to(() => const AllProducts())),
                  const SizedBox(height: AppSizes.spaceBtwItems),

                  // -- Popular Products
                  AppGridLayout(
                      itemCount: 4,
                      itemBuilder: (_, index) =>
                          const AppProductCardVertical()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
