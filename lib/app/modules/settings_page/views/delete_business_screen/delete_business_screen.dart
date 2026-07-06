import '../../../../../exports.dart';
import '../../../../utils/firebase_events.dart';
import '../../controllers/settings_page_controller.dart';

class DeleteBusinessScreen extends StatefulWidget {
  const DeleteBusinessScreen({super.key});

  @override
  State<DeleteBusinessScreen> createState() => _DeleteBusinessScreenState();
}

class _DeleteBusinessScreenState extends State<DeleteBusinessScreen> {
  final SettingsPageController controller = Get.find();

  @override
  void initState() {
    FirebaseEvents.setFirebaseEvent('delete_business_screen', {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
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
          'Delete Business Profile',
          style:
              TextStyles.semiBold(20.spMax, fontColor: AppColors.blueShade2nd),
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
                            'Once you confirm, all of your Business Profile \ndata will be ',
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
                controller.deleteBusinessWarningDialog(pl);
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
              Container(
                height: 200.h,
                width: 200.w,
                decoration: BoxDecoration(
                  color: AppColors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.webStock,
                    width: 2.0,
                  ),
                ),
                child: Center(
                  child: Container(
                    height: 140.h,
                    width: 140.w,
                    decoration: BoxDecoration(
                      color: AppColors.transparent,
                      shape: BoxShape.circle,
                      image: (appController.selectedBusiness?.logo != null)
                          ? DecorationImage(
                              image: NetworkImage(
                                appController.selectedBusiness!.logo!,
                              ),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: (appController.selectedBusiness?.logo == null)
                        ? Assets.icons.icDeleteBusinessPerson.svg()
                        : null,
                  ),
                ),
              ),
              Gap(14.h),
              Text(
                appController.selectedBusiness?.name ?? '',
                style: TextStyles.semiBold(
                  22.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(70.h),
              Text(
                'Delete Business Profile?',
                style: TextStyles.semiBold(
                  24.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              Gap(25.h),
              Text(
                'Permanently delete your business profile and all related data.',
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
