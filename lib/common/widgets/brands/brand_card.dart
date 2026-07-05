import 'package:ecommerce_fixed/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce_fixed/common/widgets/images/circular_image.dart';
import 'package:ecommerce_fixed/common/widgets/texts/brand_title_text_with_verified_icon.dart';
import 'package:ecommerce_fixed/utils/constants/colors.dart';
import 'package:ecommerce_fixed/utils/constants/enum.dart';
import 'package:ecommerce_fixed/utils/constants/image_strings.dart';
import 'package:ecommerce_fixed/utils/constants/sizes.dart';
import 'package:ecommerce_fixed/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class AppBrandCard extends StatelessWidget {
  const AppBrandCard({
    super.key,
    this.onTap,
    required this.showBorder,
  });

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = AppHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      // Container Design
      child: AppRoundedContainer(
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        padding: const EdgeInsets.all(AppSizes.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // -- Icon
            Flexible(
              child: AppCircularImage(
                isNetworkImage: false,
                image: AppImages.clothIcon,
                backgroundColor: Colors.transparent,
                overlayColor: isDark ? AppColors.white : AppColors.black,
              ),
            ),
            const SizedBox(width: AppSizes.spaceBtwItems / 2),

            // -- Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBrandTitleWithVerifiedIcon(
                      title: 'Asus', brandTextSize: TextSizes.large),
                  Text(
                    '256 products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
