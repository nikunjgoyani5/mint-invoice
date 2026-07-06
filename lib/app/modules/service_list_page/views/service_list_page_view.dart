import '../../../service/money_formatter.dart';
import '../../../utils/app_image_viewer.dart';

import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/request/service_collection_response_model.dart';
import '../../product_list_page/views/product_loading_widget.dart';
import '../controllers/service_list_page_controller.dart';

part 'service_collection_card_view.dart';

part 'service_collection_service_list_view.dart';

part 'service_collection_tile_view.dart';

part 'service_collection_view.dart';

part 'services_card_view.dart';

part 'services_tile_view.dart';

part 'services_view.dart';

class ServiceListPageView extends GetView<ServiceListPageController> {
  const ServiceListPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (controller) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            ),
            title: Obx(() => Text(
                  controller.isServicesSelected == true
                      ? 'Services'
                      : 'Collection',
                  style: TextStyles.semiBold(22.sp,
                      fontColor: AppColors.blueShade2nd),
                )),
            actions: [
              // InkWell(
              //   child: Assets.icons.scan.svg(),
              //   onTap: () {},
              // ),
              TextButton(
                  onPressed: () {
                    HapticFeedback.vibrate();
                    if (controller.isServicesSelected) {
                      Get.toNamed(
                        Routes.SERVICE_CREATE_PAGE,
                        arguments: [null, controller.data],
                      );
                    } else {
                      Get.toNamed(Routes.SERVICE_CREATE_COLLECTION_PAGE);
                    }
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.add,
                        color: AppColors().dynamicThemeColor,
                      ),
                      Text(
                        'Add New',
                        style: TextStyles.regular(
                          17.sp,
                          fontColor: AppColors().dynamicThemeColor,
                        ),
                      )
                    ],
                  )),
              // (controller.isServicesSelected == true &&
              //             controller.serviceList.isNotEmpty) ||
              //         (controller.isServicesSelected == false &&
              //             controller.collectionList.isNotEmpty)
              //     ? IconButton(
              //         onPressed: () {
              //           controller.isSearchEnable = !controller.isSearchEnable;
              //           if (controller.isSearchEnable == false) {
              //             controller.searchController.clear();
              //             controller.searchServiceList('');
              //             controller.searchCollectionList('');
              //           }
              //           controller.update();
              //         },
              //         icon: Assets.icons.search.svg(),
              //       )
              //     : const SizedBox.shrink(),
            ],
          ),
          /*floatingActionButton: InkWell(
            borderRadius: BorderRadius.circular(35.r),
            child: Assets.images.createNewDarkBtn.svg(),
            onTap: () {
              HapticFeedback.vibrate();
              if (controller.isServicesSelected) {
                Get.toNamed(Routes.SERVICE_CREATE_PAGE);
              } else {
                Get.toNamed(Routes.SERVICE_CREATE_COLLECTION_PAGE);
              }
            },
          ),*/
          /* floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,*/
          backgroundColor: AppColors.webBg,
          body: ListView(
            // padding: EdgeInsets.all(20.sp),
            children: [
              Gap(20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(() => GestureDetector(
                        onTap: () {
                          controller.isServicesSelected = true;
                          controller.searchController.clear();
                          appController.closeKeyboard();
                          controller.searchServiceList('');
                          controller.update();
                        },
                        child: AnimatedContainer(
                          duration: 200.milliseconds,
                          height: 30.sp,
                          width: 120.sp,
                          decoration: BoxDecoration(
                            color: controller.isServicesSelected == true
                                ? AppColors().dynamicThemeColor
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                          child: Center(
                            child: Text(
                              'Services',
                              style: TextStyles.medium(
                                16.sp,
                                fontColor: controller.isServicesSelected == true
                                    ? AppColors.white
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      )),
                  Gap(16.sp),
                  Obx(() => GestureDetector(
                        onTap: () {
                          controller.isServicesSelected = false;
                          controller.searchController.clear();
                          appController.closeKeyboard();
                          controller.searchCollectionList('');
                          controller.update();
                        },
                        child: AnimatedContainer(
                          duration: 200.milliseconds,
                          height: 30.sp,
                          width: 120.sp,
                          decoration: BoxDecoration(
                            color: controller.isServicesSelected == false
                                ? AppColors().dynamicThemeColor
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                          child: Center(
                            child: Text(
                              'Collection',
                              style: TextStyles.medium(
                                16.sp,
                                fontColor:
                                    controller.isServicesSelected == false
                                        ? AppColors.white
                                        : null,
                              ),
                            ),
                          ),
                        ),
                      )),
                ],
              ).paddingSymmetric(horizontal: 20),
              Gap(15.sp),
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
                      height: 35.h,
                      width: 35.w,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: Obx(() {
                        if (controller.tileTypeMenuSelected == false) {
                          return Assets.icons.cardMenu.svg();
                        } else {
                          return Assets.icons.tileMenu.svg();
                        }
                      })),
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: 20),
              Gap(12.sp),
              CommonTextField(
                hintText: 'Search...',
                fillColor: AppColors.white,
                controller: controller.searchController,
                prefixIcon: SizedBox(
                  height: 18.sp,
                  width: 18.sp,
                  child: Center(child: Assets.icons.search.svg()),
                ),
                onChanged: (newVal) async {
                  if (controller.isServicesSelected) {
                    controller.searchServiceList(newVal);
                  } else {
                    controller.searchCollectionList(newVal);
                  }
                },
              ).paddingSymmetric(horizontal: 20),
              Gap(15.sp),
              Obx(() {
                if (controller.isServicesSelected == true) {
                  return const ServicesView();
                } else {
                  return const ServiceCollectionView();
                }
              }).paddingSymmetric(horizontal: 20),
            ],
          ),
          bottomNavigationBar: (controller.data == 'Inventory')
              ? const SizedBox.shrink()
              : ((controller.data == 'Invoice' &&
                          controller.createInvoicePageController
                              .selectedServices.isNotEmpty) ||
                      (controller.data == 'Estimate' &&
                          controller.createEstimatePageController
                              .selectedServices.isNotEmpty) ||
                      (controller.data == 'Purchase' &&
                          controller.createPurchaseRecordPageController
                              .selectedServices.isNotEmpty) ||
                      (controller.data == 'Purchase List' &&
                          controller.createPurchaseListPageController
                              .selectedServices.isNotEmpty))
                  ? Padding(
                      padding:
                          EdgeInsets.only(bottom: Platform.isIOS ? 25.h : 0.h),
                      child: Row(
                        children: [
                          Expanded(
                              child: InkWell(
                            onTap: () async {
                              if (controller.data == 'Invoice') {
                                controller.createInvoicePageController
                                    .selectedServices
                                    .clear();
                                controller.createInvoicePageController.update();
                              } else if (controller.data == 'Estimate') {
                                controller.createEstimatePageController
                                    .selectedServices
                                    .clear();
                                controller.createEstimatePageController
                                    .update();
                              }
                              controller.update();
                              await appController
                                  .getAllServicesOfCurrentBusiness();
                            },
                            child: Container(
                              height: 65.h,
                              color: AppColors.blueShade2nd,
                              child: Center(
                                child: Text(
                                  'Clear Selection',
                                  style: TextStyles.semiBold(20.sp,
                                      fontColor: AppColors.white),
                                ),
                              ),
                            ),
                          )),
                          Expanded(
                              child: InkWell(
                            onTap: () {
                              Get.back();
                            },
                            child: Container(
                              height: 65.h,
                              color: AppColors().dynamicThemeColor,
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Text(
                                    //   (controller.data == 'Invoice')
                                    //       ? '${controller.createInvoicePageController.selectedServices.length} items added'
                                    //       : (controller.data == 'Estimate')
                                    //           ? '${controller.createEstimatePageController.selectedServices.length} items added'
                                    //           : '${controller.createInvoicePageController.selectedServices.length} items added',
                                    //   style: TextStyles.semiBold(20.sp,
                                    //       fontColor: AppColors.white),
                                    // ),
                                    Text(
                                      (controller.data == 'Invoice')
                                          ? controller
                                                      .createInvoicePageController
                                                      .selectedServices
                                                      .length <=
                                                  1
                                              ? '${controller.createInvoicePageController.selectedServices.length} item added'
                                              : '${controller.createInvoicePageController.selectedServices.length} items added'
                                          : (controller.data == 'Estimate')
                                              ? controller
                                                          .createEstimatePageController
                                                          .selectedServices
                                                          .length <=
                                                      1
                                                  ? '${controller.createEstimatePageController.selectedServices.length} item added'
                                                  : '${controller.createEstimatePageController.selectedServices.length} items added'
                                              : '',
                                      style: TextStyles.semiBold(20.sp,
                                          fontColor: AppColors.white),
                                    ),
                                    Gap(20.sp),
                                    Assets.icons.nextArrow.svg()
                                  ],
                                ),
                              ),
                            ),
                          )),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
      );
    });
  }
}
