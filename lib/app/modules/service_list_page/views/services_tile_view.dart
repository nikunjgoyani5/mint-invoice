part of 'service_list_page_view.dart';

class ServicesTileView extends GetView<ServiceListPageController> {
  const ServicesTileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (controller) {
      return Padding(
        padding: EdgeInsets.only(bottom: 10.h),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => Gap(12.sp),
          itemCount: controller.serviceList.length,
          itemBuilder: (context, index) {
            ServiceData service = controller.serviceList[index];
            return Container(
              height: 120.h,
              width: Get.width,
              decoration: BoxDecoration(
                color: (service.selectedQuantity ?? 0) == 0
                    ? AppColors.white
                    : AppColors().dynamicThemeColor.withOpacity(.15),
                border: Border.all(
                  color: (service.selectedQuantity ?? 0) == 0
                      ? AppColors.white
                      : AppColors().dynamicThemeColor,
                ),
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.tileBoxShadow,
                    spreadRadius: 0,
                    blurRadius: 0,
                    offset: Offset(0, 2),
                  ),
                ],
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
                            '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(service.sellingPrice?.toString() ?? '0'))}',
                            // '${appController.currencySymbolOnly} ${double.parse(service.sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.black),
                          ),
                        ],
                      ),
                    ),
                    if (controller.data != 'Inventory')
                      QtyButton(
                        width: 120.w,
                        height: 35.h,
                        initialValue: service.selectedQuantity,
                        onQtyChanged: (p0, totalQty) {
                          controller.onChangeQtyFunc(p0, service);
                          service.selectedQuantity = p0;
                          for (var element in appController.collectionList) {
                            for (var services in element.services!) {
                              if (services == service) {
                                services.selectedQuantity = p0;
                              }
                            }
                          }
                        },
                        onQtyTap: () {
                          controller.openQuantitySheet(
                            index: index,
                            service: service,
                          );
                        },
                      )
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
