part of 'service_list_page_view.dart';

class ServicesCardView extends GetView<ServiceListPageController> {
  String? page;
  String? collectionID;
  ServicesCardView({super.key, this.page, this.collectionID});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (controller) {
      return (page == 'CollectionList' &&
              (controller.selectedCollection[0].services?.isEmpty ?? true))
          ? Column(
              children: [
                Gap(200.h),
                Center(
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                ),
              ],
            )
          : (page == null && (controller.serviceList.isEmpty))
              ? Column(
                  children: [
                    Gap(200.h),
                    Center(
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  ],
                )
              : Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 170 / 230,
                    ),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: (page == 'CollectionList')
                        ? controller.selectedCollection[0].services!.length
                        : controller.serviceList.length,
                    itemBuilder: (context, index) {
                      ServiceData service;
                      if (page == 'CollectionList') {
                        service =
                            controller.selectedCollection[0].services![index];
                      } else {
                        service = controller.serviceList[index];
                      }
                      return GestureDetector(
                        onLongPress: () {
                          if (page == 'CollectionList') {
                            controller.onLongPresseed(
                              service,
                              collectionID: collectionID,
                              isFromCollection: true,
                            );
                          } else {
                            controller.onLongPresseed(service);
                          }
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: (service.selectedQuantity ?? 0) == 0
                                ? AppColors.white
                                : AppColors()
                                    .dynamicThemeColor
                                    .withOpacity(0.2),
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
                                  offset: Offset(0, 3)),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.onTapService(service);
                                },
                                child: SizedBox(
                                  height: (controller.data != 'Inventory')
                                      ? 120.h
                                      : 145.h,
                                  width: Get.size.width,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10.r),
                                      topRight: Radius.circular(10.r),
                                    ),
                                    child: AppImageViewer.showNetworkImage(
                                        url: service.thumbnail,
                                        boxFit: BoxFit.cover),
                                  ),
                                ),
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
                              Gap(10.h),
                              if (controller.data != 'Inventory')
                                QtyButton(
                                  width: 120.w,
                                  height: 35.h,
                                  initialValue: (page == 'CollectionList')
                                      ? controller.selectedCollection[0]
                                          .services![index].selectedQuantity
                                      : controller
                                          .serviceList[index].selectedQuantity,
                                  onQtyTap: () {
                                    controller.openQuantitySheet(
                                      index: index,
                                      service: service,
                                    );
                                  },
                                  onQtyChanged: (p0, totalQty) {
                                    if (page == 'CollectionList') {
                                      controller.onChangeQtyFunc(
                                          p0,
                                          controller.selectedCollection[0]
                                              .services![index]);
                                      controller
                                          .selectedCollection[0]
                                          .services![index]
                                          .selectedQuantity = p0;
                                      for (var element
                                          in controller.serviceList) {
                                        if (controller.selectedCollection[0]
                                                .services![index].id ==
                                            element.id) {
                                          element.selectedQuantity = p0;
                                        }
                                      }
                                    } else {
                                      controller.onChangeQtyFunc(
                                          p0, controller.serviceList[index]);
                                      controller.serviceList[index]
                                          .selectedQuantity = p0;
                                      for (var element
                                          in controller.selectedCollection) {
                                        for (var services
                                            in element.services!) {
                                          if (services.id ==
                                              controller.selectedCollection[0]
                                                  .services![index].id) {
                                            services.selectedQuantity = p0;
                                          }
                                        }
                                      }
                                    }
                                    // controller.onChangeQtyFunc(p0, service);
                                    // service.selectedQuantity = p0;
                                    // for (var element
                                    //     in appController.collectionList) {
                                    //   for (var services in element.services!) {
                                    //     if (services == service) {
                                    //       services.selectedQuantity = p0;
                                    //     }
                                    //   }
                                    // }
                                  },
                                )
                              //     ],
                              //   ),
                              // ),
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
