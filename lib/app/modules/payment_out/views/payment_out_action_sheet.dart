part of 'payment_out_view.dart';

class PaymentOutActionSheet extends StatelessWidget {
  final PaymentOutData data;
  const PaymentOutActionSheet({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    PaymentOutController controller = Get.find();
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
            // GestureDetector(
            //   onTap: () async {
            //     Get.back();
            //     await FileStoreLocalStorageUtils.openDownloadedFile(
            //         context, data.templateUrl!, pl);
            //   },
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
            //             child: Assets.icons.visible
            //                 .svg(color: AppColors().dynamicThemeColor, height: 20, width: 20),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Open in...',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            // GestureDetector(
            //   onTap: () async {
            //     Get.back();
            //     await FileStoreLocalStorageUtils.shareReport(
            //         context, data.templateUrl!, pl);
            //   },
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
            //             child: Assets.icons.share
            //                 .svg(color: AppColors().dynamicThemeColor, height: 16, width: 16),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Share',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            // GestureDetector(
            //   onTap: () async {
            //     Get.back();
            //     await FileStoreLocalStorageUtils.openDownloadedFile(
            //         context, data.templateUrl!, pl);
            //   },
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
            //             child: Assets.icons.download.svg(
            //               color: AppColors().dynamicThemeColor,
            //               height: 22.sp,
            //               width: 22.sp,
            //             ),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Download',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            /*  GestureDetector(
              onTap: () {
                Get.back();
                Get.to(() => CreatePaymentOutView(paymentOutData: data));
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
                        child: Assets.icons.editPenWhite.svg(
                          color: AppColors().dynamicThemeColor,
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Edit',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),*/
            GestureDetector(
              onTap: () {
                Get.back();
                Get.bottomSheet(
                  CommonDeleteWarningBottomSheet(
                    onCancel: () {
                      Get.back();
                    },
                    onClose: () {
                      Get.back();
                    },
                    onDelete: () async {
                      await controller.deletePaymentOut(pl, id: data.id!);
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
            // ),GestureDetector(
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
            // GestureDetector(
            //   onTap: () {
            //     controller.saveDuplicatePaymentOutData(pl, data: data);
            //   },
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
            //             child: Assets.icons.duplicate.svg(
            //               color: AppColors().dynamicThemeColor,
            //               height: 18,
            //               width: 18,
            //             ),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Duplicate',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
