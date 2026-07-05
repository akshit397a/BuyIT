import 'package:ecommerce_fixed/common/widgets/appbar/appbar.dart';
import 'package:ecommerce_fixed/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:ecommerce_fixed/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_fixed/shimmer.dart';
import 'package:ecommerce_fixed/utils/constants/colors.dart';
import 'package:ecommerce_fixed/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyHomeAppBar extends StatelessWidget {
  const MyHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());
    return MyAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppTexts.homeAppbarTitle,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .apply(color: AppColors.black)),
          Obx(() {
            if(controller.profileLoading.value){
              return const AppShimmerEffect(width: 80, height: 15);
            } else {
              return Text(controller.user.value.fullName,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .apply(color: AppColors.black));
            } 
          },
          ),
        ],
      ),
      actions: [
        AppCartCounterIcon(
          onPressed: () {},
          iconColor: AppColors.white,
          counterBgColor: AppColors.red,
          counterTextColor: AppColors.white,
        ),
      ],
    );
  }
}
