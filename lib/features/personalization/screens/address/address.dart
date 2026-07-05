import 'package:ecommerce_fixed/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_fixed/features/personalization/screens/address/add_new_address.dart';
import 'package:ecommerce_fixed/features/personalization/screens/address/widgets/single_address.dart';
import 'package:ecommerce_fixed/utils/constants/colors.dart';
import 'package:ecommerce_fixed/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          onPressed: () => Get.to(() => const AddNewAddressScreen()),
          child: const Icon(Iconsax.add, color: AppColors.white),
        ),
        appBar: MyAppBar(
          showBackArrow: true,
          title: Text('Addresses',
              style: Theme.of(context).textTheme.headlineSmall),
        ),
        body: const SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(AppSizes.defaultSpace),
            child: Column(
              children: [
                AppSingleAddress(selectedAddress: false),
                AppSingleAddress(selectedAddress: true),
              ],
            ),
          ),
        ));
  }
}
