import 'package:custom_rating_bar/custom_rating_bar.dart';
import '../../../exports.dart';

class CommonRatingDialog extends StatelessWidget {
  final void Function(double rating) onSubmit;
  final void Function(double rating) onCancel;
  CommonRatingDialog(
      {super.key, required this.onSubmit, required this.onCancel});
  double rating = 0.0;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
      iconPadding: EdgeInsets.zero,
      titlePadding: EdgeInsets.zero,
      buttonPadding: EdgeInsets.zero,
      actionsPadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gap(20.h),
          Text(
            'RATE US',
            style: TextStyles.semiBold(
              20.sp,
              fontColor: AppColors.grey929da9,
            ),
          ).paddingSymmetric(horizontal: 30.w),
          Gap(16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RatingBar(
                onRatingChanged: (val) {
                  rating = val;
                },
                isHalfAllowed: false,
                initialRating: rating,
                maxRating: 5,
                size: 62.sp,
                filledIcon: Icons.star_sharp,
                filledColor: AppColors.yellowFEAF06,
                emptyIcon: Icons.star_border_sharp,
                emptyColor: AppColors.grey929da9,
              ),
            ],
          ),
          Gap(16.h),
          const Divider(
            color: AppColors.webBg,
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      onCancel(rating);
                    },
                    child: Text(
                      'Cancel',
                      style: TextStyles.semiBold(
                        22.sp,
                        fontColor: AppColors.grey929da9,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: 60.h,
                width: 1.w,
                color: AppColors.webBg,
              ),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      onSubmit(rating);
                    },
                    child: Text(
                      'Submit',
                      style: TextStyles.semiBold(
                        22.sp,
                        fontColor: AppColors.green,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: 30.w),
          Gap(10.h),
        ],
      ),
    );
  }
}

showCommonRatingDialog({
  required void Function(double val) onSubmit,
  required void Function(double val) onCancel,
}) {
  Get.dialog(
    CommonRatingDialog(
      onSubmit: onSubmit,
      onCancel: onCancel,
    ),
  );
}
