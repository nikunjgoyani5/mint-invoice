part of 'purchase_list_page_view.dart';

class PurchaseListActionSheet extends StatelessWidget {
  final PurchaseListData data;
  const PurchaseListActionSheet({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    PurchaseListPageController purchaseListPageController = Get.find();
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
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
              data.status != 'draft'
                  ? Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                            Get.toNamed(
                              Routes.CREATE_PURCHASE_LIST_PAGE,
                              arguments: data,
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
                                        color: AppColors.f9f9f9,
                                        shape: BoxShape.circle),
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
                        ),
                        GestureDetector(
                          onTap: () {
                            log(data.id!);
                            Get.back();
                            Get.bottomSheet(
                              CommonDeleteWarningBottomSheet(
                                onClose: () {
                                  Get.back();
                                },
                                onCancel: () {
                                  Get.back();
                                },
                                onDelete: () {
                                  purchaseListPageController.deletePurchaseList(
                                    pl,
                                    id: data.id!,
                                  );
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
                                        color: AppColors.f9f9f9,
                                        shape: BoxShape.circle),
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
                        //                 color: AppColors.f9f9f9,
                        //                 shape: BoxShape.circle),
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
                        //     purchaseListPageController
                        //         .onPressedDuplicatePurchaseList(pl, data: data);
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
                        //                 color: AppColors.f9f9f9,
                        //                 shape: BoxShape.circle),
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
                    )
                  : GestureDetector(
                      onTap: () {
                        Get.back();
                        Get.bottomSheet(
                          CommonDeleteWarningBottomSheet(
                            onClose: () {
                              Get.back();
                            },
                            onCancel: () {
                              Get.back();
                            },
                            onDelete: () {
                              purchaseListPageController
                                  .deleteDraftPurchaseList(pl, id: data.id!);
                            },
                          ),
                          isScrollControlled: true,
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
                                    color: AppColors.f9f9f9,
                                    shape: BoxShape.circle),
                                alignment: Alignment.center,
                                child: Assets.icons.deleteGreen.svg(
                                    color: AppColors().dynamicThemeColor,
                                    height: 20,
                                    width: 20),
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
            ],
          )),
    );
  }
}
