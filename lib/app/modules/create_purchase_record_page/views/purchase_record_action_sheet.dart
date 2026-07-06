part of 'create_purchase_record_page_view.dart';

class PurchaseRecordActionSheet extends StatelessWidget {
  final PurchaseData data;
  final bool isAllData;

  const PurchaseRecordActionSheet({
    super.key,
    required this.data,
    this.isAllData = false,
  });

  @override
  Widget build(BuildContext context) {
    CreatePurchaseRecordPageController controller;
    if (CreatePurchaseRecordPageController().initialized == false) {
      controller = Get.put(CreatePurchaseRecordPageController());
    } else {
      controller = Get.find<CreatePurchaseRecordPageController>();
    }
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Actions',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            GestureDetector(
              onTap: () async {
                Get.back();
                if (appController.isUserGuest) {
                  showGuestAlertDailoge();
                } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                    appController.withoutIAPUsingFeatureCount) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                      context, data.purchaseOrderUrl ?? '', pl);
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                      context, data.purchaseOrderUrl ?? '', pl);
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.openDownloadedFile(
                        context, data.purchaseOrderUrl ?? '', pl);
                  } else {
                    Get.to(() => const SendInvoiceIapScreen(
                          page: 'Preview',
                        ));
                  }
                }
              },
              child: Container(
                height: 50,
                width: Get.width,
                color: AppColors.transparent,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: const BoxDecoration(
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.visible.svg(
                            color: AppColors().dynamicThemeColor,
                            height: 20,
                            width: 20),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Open in...',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () async {
                Get.back();
                if (appController.isUserGuest) {
                  showGuestAlertDailoge();
                } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                    appController.withoutIAPUsingFeatureCount) {
                  await FileStoreLocalStorageUtils.shareReport(
                      context, data.purchaseOrderUrl ?? '', pl, 'Share');
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.shareReport(
                      context, data.purchaseOrderUrl ?? '', pl, 'Share');
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.shareReport(
                        context, data.purchaseOrderUrl ?? '', pl, 'Share');
                  } else {
                    Get.to(() => const SendInvoiceIapScreen(
                          page: 'Send',
                        ));
                  }
                }
              },
              child: Container(
                height: 50,
                width: Get.width,
                color: AppColors.transparent,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: const BoxDecoration(
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.share.svg(
                            color: AppColors().dynamicThemeColor,
                            height: 16,
                            width: 16),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Share',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () async {
                Get.back();

                if (appController.isUserGuest) {
                  showGuestAlertDailoge();
                } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                    appController.withoutIAPUsingFeatureCount) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                      context, data.purchaseOrderUrl ?? '', pl);
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                      context, data.purchaseOrderUrl ?? '', pl);
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.openDownloadedFile(
                        context, data.purchaseOrderUrl ?? '', pl);
                  } else {
                    Get.to(() => const SendInvoiceIapScreen(
                          page: 'Download',
                        ));
                  }
                }
              },
              child: Container(
                height: 50,
                width: Get.width,
                color: AppColors.transparent,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: const BoxDecoration(
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.download.svg(
                          color: AppColors().dynamicThemeColor,
                          height: 22.sp,
                          width: 22.sp,
                        ),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Download',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () async {
                Get.back();
                Get.bottomSheet(
                  CommonDeleteWarningBottomSheet(
                    onClose: () {
                      Get.back();
                    },
                    onCancel: () {
                      Get.back();
                    },
                    onDelete: () async {
                      // controller.deletePurchaseOrder(pl, id: data.id!);
                      if (data.status?.toLowerCase() == 'draft') {
                        controller.deleteDraftPurchaseOrder(pl, id: data.id!);
                      } else {
                        controller.deletePurchaseOrder(pl,
                            id: data.id!, isAllData: isAllData);
                      }
                    },
                  ),
                );
              },
              child: Container(
                height: 50,
                width: Get.width,
                color: AppColors.transparent,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: const BoxDecoration(
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.deleteGreen.svg(
                          color: AppColors().dynamicThemeColor,
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Delete',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
            // GestureDetector(
            //   child: Container(
            //     height: 50,
            //     width: Get.width,
            //     color: AppColors.transparent,
            //     alignment: Alignment.centerLeft,
            //     child: Row(
            //       children: [
            //         Align(
            //           alignment: Alignment.centerLeft,
            //           child: Container(
            //             height: 42,
            //             width: 42,
            //             decoration: const BoxDecoration(
            //                 color: AppColors.f9f9f9, shape: BoxShape.circle),
            //             alignment: Alignment.center,
            //             child: Assets.icons.print.svg(
            //               color: AppColors().dynamicThemeColor,
            //               height: 18,
            //               width: 18,
            //             ),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Print',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            (data.status?.toLowerCase() != 'draft')
                ? GestureDetector(
                    onTap: () {
                      Get.back();
                      controller.createDuplicatePurchaseRecord(pl,
                          purchaseData: data, isAllData: isAllData);
                    },
                    child: Container(
                      height: 50,
                      width: Get.width,
                      color: AppColors.transparent,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 42,
                              width: 42,
                              decoration: const BoxDecoration(
                                  color: AppColors.f9f9f9,
                                  shape: BoxShape.circle),
                              alignment: Alignment.center,
                              child: Assets.icons.duplicate.svg(
                                color: AppColors().dynamicThemeColor,
                                height: 18,
                                width: 18,
                              ),
                            ),
                          ),
                          Gap(30.w),
                          Text(
                            'Duplicate',
                            style: TextStyles.semiBold(20.sp),
                          )
                        ],
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
