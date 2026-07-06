import '../../../../exports.dart';
import '../controllers/invoice_tracker_controller.dart';
import '../controllers/invoice_tracker_enums.dart';
import 'create_invoice_tracker.dart';
import 'invoice_tracker_card_view.dart';
import 'invoice_tracker_tile_view.dart';

class InvoiceTrackerView extends GetView<InvoiceTrackerController> {
  const InvoiceTrackerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.webBg,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Invoice Tracker',
          style: TextStyles.semiBold(
            20.spMax,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 23.sp),
            child: InkWell(
              onTap: () {},
              child: Center(child: Assets.icons.search.svg()),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(35.r),
            onTap: () {
              Get.to(() => const CreateInvoiceTracker());
            },
            child: Assets.images.createNewDarkBtn.svg(),
          ),
          Gap(6.w),
          InkWell(
            onTap: () {},
            child: Container(
              height: 60.h,
              width: 60.w,
              decoration: BoxDecoration(
                color: AppColors().dynamicThemeColor,
                shape: BoxShape.circle,
              ),
              child: Assets.icons.camera.svg(
                height: 40.h,
                width: 40.w,
                fit: BoxFit.scaleDown,
              ),
              // child: SvgPicture.asset(
              //   'assets/icons/camera.svg',
              //   height: 40.h,
              //   width: 40.w,
              //   fit: BoxFit.scaleDown,
              // ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(20.h),
            SizedBox(
              height: 40.h,
              child: ListView(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: InvoiceStatus.values
                    .map((e) => Obx(
                          () => Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6.5.sp),
                            child: GestureDetector(
                              onTap: () {
                                controller.onTypeChanged(e);
                              },
                              child: Container(
                                height: 31.h,
                                width: 121.w,
                                decoration: BoxDecoration(
                                  color: controller.selectedType == e
                                      ? AppColors().dynamicThemeColor
                                      : AppColors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Center(
                                  child: Text(
                                    e.name,
                                    style: TextStyles.bold(
                                      17.sp,
                                      fontColor: controller.selectedType == e
                                          ? AppColors.white
                                          : AppColors.blueShade2nd,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            Gap(26.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.sp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'RECENT',
                      children: [
                        TextSpan(
                          text: ' & CREATE',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      ],
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors().dynamicThemeColor),
                    ),
                  ),
                  GestureDetector(
                    onTap: controller.menuTypeChanged,
                    child: Container(
                      height: 30.sp,
                      width: 30.sp,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Obx(() {
                          if (controller.tileTypeMenuSelected) {
                            return Assets.icons.cardMenu.svg();
                          } else {
                            return Assets.icons.tileMenu.svg();
                          }
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(12.h),
            Obx(() {
              if (!controller.tileTypeMenuSelected) {
                return const InvoiceTrackerCardView();
              } else {
                return const InvoiceTrackerTileView();
              }
            }),
          ],
        ),
      ),
    );
  }
}
