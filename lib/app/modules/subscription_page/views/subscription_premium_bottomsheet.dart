import '../controllers/subscription_page_controller.dart';

import '../../../../exports.dart';

class SubscriptionPremiumBottomsheet
    extends GetView<SubscriptionPageController> {
  const SubscriptionPremiumBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionPageController>(builder: (ctrl) {
      return Padding(
        padding: const EdgeInsets.only(top: 50),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: AppColors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Gap(10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        Gap(30.w),
                        Text(
                          'So, what’s Premium?',
                          style: TextStyles.bold(24.sp),
                        ),
                        const Spacer(),
                        IconButton.filled(
                          style: const ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                  AppColors.transparent)),
                          onPressed: () {
                            Get.back();
                          },
                          icon: Assets.icons.close.svg(),
                        ),
                      ],
                    ),
                    Gap(5.h),
                    Text(
                      'By upgrading to Premium you unlock access to all functionalities and get the most use of Mint Invoice.',
                      style: TextStyles.medium(16.sp),
                      textAlign: TextAlign.center,
                    ).paddingSymmetric(horizontal: 20.w),
                    Gap(20.h),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: ctrl.premiumPlanFetureList.length,
                      itemBuilder: (context, i) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color:
                                    AppColors.grayDividerColor.withOpacity(0.7),
                              ),
                            ),
                          ),
                          child: ListTile(
                            minTileHeight: 55.h,
                            title: Text(
                              ctrl.premiumPlanFetureList[i]['label'].toString(),
                              style: TextStyles.medium(16.sp),
                            ),
                            trailing: Text(
                              ctrl.premiumPlanFetureList[i]['plan'].toString(),
                              style: TextStyles.semiBold(16.sp),
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
