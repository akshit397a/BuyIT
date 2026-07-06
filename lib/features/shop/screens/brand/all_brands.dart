import 'package:buyit_app/common/widgets/appbar/appbar.dart';
import 'package:buyit_app/common/widgets/brands/brand_card.dart';
import 'package:buyit_app/common/widgets/layouts/grid_layout.dart ';
import 'package:buyit_app/common/widgets/texts/section_heading.dart';
import 'package:buyit_app/features/shop/screens/brand/brand_products.dart';
import 'package:buyit_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppBar(
        title: Text('Brand'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.defaultSpace),
          child: Column(
            children: [
              // Heading
              const AppSectionHeading(title: 'Brands', showActionButton: false),
              const SizedBox(height: AppSizes.spaceBtwItems),

              // -- Brands
              AppGridLayout(
                  itemCount: 10,
                  mainAxisExtent: 80,
                  itemBuilder: (context, index) => AppBrandCard(
                        showBorder: true,
                        onTap: () => Get.to(() => const BrandProducts()),
                      )),
            ],
          ),
        ),
      ),
    );
  }
}
