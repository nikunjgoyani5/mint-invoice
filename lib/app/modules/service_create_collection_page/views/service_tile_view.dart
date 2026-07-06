import '../../../service/money_formatter.dart';
import '../../../utils/app_image_viewer.dart';

import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../controllers/service_create_collection_page_controller.dart';

class ServiceTileView extends GetView<ServiceCreateCollectionPageController> {
  const ServiceTileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceCreateCollectionPageController>(builder: (ctrl) {
      return ListView.separated(
        shrinkWrap: true,
        separatorBuilder: (context, index) => Gap(12.sp),
        itemCount: controller.serviceList.length,
        itemBuilder: (context, index) {
          ServiceData service = controller.serviceList[index];
          return GestureDetector(
            onTap: () {
              controller.onChangedTick(service, !service.isSelected!);
            },
            child: Container(
              height: 120.h,
              width: Get.width,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(5.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 17),
                      width: 67,
                      height: 67,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Center(
                        child: AppImageViewer.showNetworkImage(
                            url: service.thumbnail ?? ''),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.title ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyles.semiBold(18.sp),
                          ),
                          Gap(2.h),
                          Text(
                            '${appController.currencySymbolOnly}${moneyFormatter(double.parse(service.sellingPrice?.toString() ?? '0'))}',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.black),
                          ),
                        ],
                      ),
                    ),
                    GetBuilder<ServiceCreateCollectionPageController>(
                        builder: (ctrl) {
                      return CustomCheckbox(
                        shape: BoxShape.circle,
                        size: 20.sp,
                        value: service.isSelected!,
                        checkColor: AppColors.white,
                        activeColor: AppColors().dynamicThemeColor,
                        onChanged: (val) {
                          controller.onChangedTick(service, val);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      );
    });
  }
}
