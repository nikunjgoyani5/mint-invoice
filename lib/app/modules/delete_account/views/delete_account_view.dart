import '../../../../exports.dart';
import '../controllers/delete_account_controller.dart';
import 'select_reason_screen.dart';

class DeleteAccountView extends GetView<DeleteAccountController> {
  const DeleteAccountView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Delete account',
          style: TextStyles.semiBold(
            20.spMax,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.sp),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 123.h,
              width: Get.width,
              decoration: BoxDecoration(
                color: AppColors.yellowFCFAED,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    text: '',
                    children: <InlineSpan>[
                      TextSpan(
                        text:
                            'Once you confirm, all of your account\ndata will be ',
                        style: TextStyles.semiBold(
                          18.sp,
                          fontColor: AppColors.grey767469,
                        ),
                      ),
                      TextSpan(
                        text: 'permanently deleted',
                        style: TextStyles.semiBold(
                          18.sp,
                          fontColor: AppColors.c151617,
                        ),
                      ),
                      TextSpan(
                        text: ' and all\nprogress you made will be lost',
                        style: TextStyles.semiBold(
                          18.sp,
                          fontColor: AppColors.grey767469,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Gap(22.h),
            CommonButton(
              onPressed: () {
                Get.to(() => const SelectReasonScreen());
              },
              color: AppColors.red,
              widget: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Assets.icons.icDeleteWhite.svg(),
                  Gap(10.w),
                  Text(
                    'Delete',
                    style:
                        TextStyles.semiBold(18.sp, fontColor: AppColors.white),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Assets.images.accDeleteImg.image(
                height: 106.h,
                width: 210.w,
              ),
              Gap(106.h),
              Text(
                'We’re sad to see you go!',
                style: TextStyles.semiBold(
                  24.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(14.h),
              Text(
                'Are you sure you don’t want to reconsider?\nDid we do something wrong?',
                textAlign: TextAlign.center,
                style: TextStyles.medium(
                  18.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
