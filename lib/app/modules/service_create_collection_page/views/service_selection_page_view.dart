import '../../../../exports.dart';
import '../controllers/service_create_collection_page_controller.dart';
import 'service_card_view.dart';
import 'service_tile_view.dart';

class ServiceSelectionPageView
    extends GetView<ServiceCreateCollectionPageController> {
  const ServiceSelectionPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: controller.onPressedServiceListBack,
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Service List',
            style: TextStyles.semiBold(20, fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10) +
              (Platform.isIOS
                  ? const EdgeInsets.only(bottom: 10)
                  : EdgeInsets.zero),
          child: GetBuilder<ServiceCreateCollectionPageController>(
              builder: (ctrl) {
            if (appController.businessServices
                .any((e) => e.isSelected == true)) {
              return CommonButton(
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Add',
                      style: TextStyles.semiBold(
                        20.sp,
                        fontColor: AppColors.white,
                      ),
                    ),
                    Gap(10.w),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
                onPressed: controller.onAddService,
              );
            } else {
              return const SizedBox.shrink();
            }
            /*return CommonButton(
              widget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Add',
                    style: TextStyles.semiBold(
                      20.sp,
                      fontColor: AppColors.white,
                    ),
                  ),
                  Gap(10.w),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
              onPressed: appController.businessServices
                      .any((e) => e.isSelected == true)
                  ? controller.onAddProducts
                  : null,
            );*/
          }),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10),
          child: Column(
            children: [
              CommonTextField(
                hintText: 'Search...',
                fillColor: AppColors.white,
                controller: controller.searchController,
                onChanged: (val) {
                  controller.searchServiceList(val);
                },
                prefixIcon: SizedBox(
                  height: 18.sp,
                  width: 18.sp,
                  child: Center(child: Assets.icons.search.svg()),
                ),
              ),
              Gap(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'HISTORY',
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
                      child: Center(child: Obx(() {
                        if (controller.tileTypeMenuSelected) {
                          return Assets.icons.cardMenu.svg();
                        } else {
                          return Assets.icons.tileMenu.svg();
                        }
                      })),
                    ),
                  ),
                ],
              ),
              Gap(20.sp),
              // Gap(20.sp),
              GetBuilder<ServiceCreateCollectionPageController>(
                  builder: (ctrl) {
                return Expanded(
                  child: Obx(() {
                    if (controller.serviceList.isNotEmpty) {
                      if (!controller.tileTypeMenuSelected) {
                        return const ServiceCardView();
                      } else {
                        return const ServiceTileView();
                      }
                    } else {
                      return Center(
                        child: Text(
                          'No Service Found',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      );
                    }
                  }),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
