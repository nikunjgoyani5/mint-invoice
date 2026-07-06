import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../../utils/app_image_viewer.dart';
import '../controllers/service_create_collection_page_controller.dart';

class ServiceCardView extends GetView<ServiceCreateCollectionPageController> {
  const ServiceCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceCreateCollectionPageController>(builder: (ctrl) {
      return GridView.builder(
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 180 / 200,
        ),
        // physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.serviceList.length,
        itemBuilder: (context, index) {
          ServiceData service = controller.serviceList[index];
          return GestureDetector(
            onTap: () {
              if (service.isSelected == true) {
                controller.onChangedTick(service, false);
              } else {
                controller.onChangedTick(service, true);
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: const [
                  BoxShadow(
                      color: AppColors.tileBoxShadow,
                      spreadRadius: 0,
                      blurRadius: 0,
                      offset: Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        height: 150.h,
                        width: Get.size.width,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.r),
                            topRight: Radius.circular(10.r),
                          ),
                          child: AppImageViewer.showNetworkImage(
                              url: service.thumbnail, boxFit: BoxFit.cover),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: CustomCheckbox(
                            shape: BoxShape.circle,
                            size: 25.sp,
                            value: service.isSelected!,
                            checkColor: AppColors.white,
                            activeColor: AppColors().dynamicThemeColor,
                            onChanged: (val) {
                              controller.onChangedTick(service, val);
                            }),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        service.title ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyles.bold(18.sp),
                      ).paddingSymmetric(horizontal: 5),
                      Text(
                        '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(service.sellingPrice?.toString() ?? '0'))}',
                        // '${appController.currencySymbolOnly} ${double.parse(service.sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
                        style: TextStyles.medium(16.sp),
                      ),
                    ],
                  ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: 14.sp,
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Padding(
                  //         padding: const EdgeInsets.symmetric(vertical: 10),
                  //         child: Row(
                  //           children: [
                  //             Expanded(
                  //               child: Text(
                  //                 service.title ?? '',
                  //                 style: TextStyles.semiBold(16.sp),
                  //               ),
                  //             ),
                  //             CustomCheckbox(
                  //                 shape: BoxShape.circle,
                  //                 size: 20.sp,
                  //                 value: service.isSelected ?? false,
                  //                 checkColor: AppColors.white,
                  //                 activeColor: AppColors().dynamicThemeColor,
                  //                 onChanged: (val) {
                  //                   controller.onChangedTick(service, val);
                  //                 })
                  //             // Material(
                  //             //   color: AppColors.transparent,
                  //             //   clipBehavior: Clip.hardEdge,
                  //             //   shape: const CircleBorder(),
                  //             //   child: InkWell(
                  //             //     onTap: () =>
                  //             //         controller.selected = !controller.selected,
                  //             //     child: SizedBox(
                  //             //       height: 20,
                  //             //       width: 20,
                  //             //       child: Obx(() {
                  //             //         if (controller.selected) {
                  //             //           return Assets.icons.checked.svg();
                  //             //         } else {
                  //             //           return Assets.icons.unchecked.svg();
                  //             //         }
                  //             //       }),
                  //             //     ),
                  //             //   ),
                  //             // )
                  //           ],
                  //         ),
                  //       ),
                  //       Center(
                  //         child: Container(
                  //           margin: EdgeInsets.symmetric(vertical: 3.sp),
                  //           width: 78,
                  //           height: 90,
                  //           clipBehavior: Clip.hardEdge,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(7),
                  //           ),
                  //           child: AppImageViewer.showNetworkImage(
                  //               url: service.thumbnail),
                  //         ),
                  //       ),
                  //       Text(
                  //         service.description ?? '',
                  //         style: TextStyles.medium(14.sp,
                  //             fontColor: AppColors.grey929da9),
                  //         maxLines: 2,
                  //         overflow: TextOverflow.ellipsis,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // const Spacer(),
                  // const Separator(
                  //   color: AppColors.d9d9d9,
                  // ),
                  // Padding(
                  //   padding:
                  //       const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         '${appController.currencySymbol} ${(service.priceWithTax ?? service.priceWithoutTax)}',
                  //         style: TextStyles.semiBold(18.sp,
                  //             fontColor: AppColors().dynamicThemeColor),
                  //       ),
                  //       // Row(
                  //       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       //   children: [
                  //       //     Text(
                  //       //       'Unit: ${service. ?? 0}',
                  //       //       style: TextStyles.medium(14.sp,
                  //       //           fontColor: AppColors.c666666),
                  //       //     ),
                  //       //   ],
                  //       // ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
