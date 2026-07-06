import 'package:buyit_app/common/widgets/appbar/appbar.dart';
import 'package:buyit_app/common/widgets/icons/circular_icon.dart';
import 'package:buyit_app/common/widgets/layouts/grid_layout.dart';
import 'package:buyit_app/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:buyit_app/features/shop/screens/home/home.dart';
import 'package:buyit_app/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title:
            Text('Wishlist', style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          AppCircularIcon(
              icon: Iconsax.add, onPressed: () => Get.to(const HomeScreen())),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.defaultSpace),
          child: Column(
            children: [
              AppGridLayout(
                  itemCount: 4,
                  itemBuilder: (_, index) => const AppProductCardVertical())
            ],
          ),
        ),
      ),
    );
  }
}
