import 'package:ecommerce_fixed/features/authentication/controllers/login/login_controller.dart';
import 'package:ecommerce_fixed/utils/constants/colors.dart';
import 'package:ecommerce_fixed/utils/constants/image_strings.dart';
import 'package:ecommerce_fixed/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSocialButtons extends StatelessWidget {
  const AppSocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.grey),
                borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: () => controller.googleSignIn(),
              icon: const Image(
                width: AppSizes.iconMd,
                height: AppSizes.iconMd,
                image: AssetImage(AppImages.google),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.spaceBtwItems),
        Flexible(
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.grey),
                borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: () {},
              icon: const Image(
                width: AppSizes.iconMd,
                height: AppSizes.iconMd,
                image: AssetImage(AppImages.facebook),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
