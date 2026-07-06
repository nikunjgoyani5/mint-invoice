part of 'purchase_return_page_view.dart';

class PurchaseReturnActionSheet extends StatelessWidget {
  final PurchaseReturnData data;

  const PurchaseReturnActionSheet({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    PurchaseReturnPageController purchaseReturnPageController = Get.find();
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
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                  );
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                  );
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.openDownloadedFile(
                      context,
                      data.purchaseReturnUrl ?? '',
                      pl,
                    );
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
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                    'Share',
                  );
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.shareReport(
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                    'Share',
                  );
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.shareReport(
                      context,
                      data.purchaseReturnUrl ?? '',
                      pl,
                      'Share',
                    );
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
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                  );
                  appController.updateUserWithoutUsingIAPFeatureCount();
                } else if (isFree) {
                  await FileStoreLocalStorageUtils.openDownloadedFile(
                    context,
                    data.purchaseReturnUrl ?? '',
                    pl,
                  );
                } else {
                  if (subActive ?? false) {
                    await FileStoreLocalStorageUtils.openDownloadedFile(
                      context,
                      data.purchaseReturnUrl ?? '',
                      pl,
                    );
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
              onTap: () {
                purchaseReturnPageController.updatePurchaseReturnStatus(
                  pl,
                  id: data.id!,
                  status: (data.isPaid == true) ? false : true,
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
                        child: Assets.icons.unpaid.svg(
                          color: AppColors().dynamicThemeColor,
                          height: 22,
                          width: 22,
                        ),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      data.isPaid == true ? 'Mark Unclear' : 'Mark Clear',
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
                      await purchaseReturnPageController
                          .deletePurchaseReturn(pl, id: data.id!);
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
            GestureDetector(
              onTap: () {
                Get.back();
                purchaseReturnPageController.createDuplicatePurchaseReturn(pl,
                    purchaseReturn: data);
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
            ),
          ],
        ),
      ),
    );
  }
}
