import '../../../../../exports.dart';
import '../../../../data/models/all_product_reaponse.dart';
import '../../../../data/models/batch_model.dart';
import '../../controllers/product_list_page_controller.dart';
import 'create_batch_view.dart';

class BatchActionSheet extends StatelessWidget {
  final Product? product;
  final BatchData? batchData;
  var streamController;
  BatchActionSheet(
      {super.key,
      required this.product,
      required this.batchData,
      this.streamController});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    ProductListPageController controller = Get.find();
    return CommonBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Action',
              style: TextStyles.bold(20.sp),
            ),
            Gap(15.h),
            GestureDetector(
              onTap: () {
                Get.back();
                Get.to(
                  () => CreateBatchView(
                    product: product,
                    isUpdate: true,
                    batch: batchData,
                    streamController: streamController,
                    page: 'Product',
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
                        child: Assets.icons.editPenWhite.svg(
                            color: AppColors().dynamicThemeColor,
                            height: 25,
                            width: 25),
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
            // GestureDetector(
            //   onTap: () {
            //     Get.back();
            //     Get.bottomSheet(
            //       CommonDeleteWarningBottomSheet(
            //         onClose: () {
            //           Get.back();
            //         },
            //         onCancel: () {
            //           Get.back();
            //         },
            //         onDelete: () async {
            //           Get.back();
            //           controller.deleteBatch(pl, streamController,
            //               product: product, batchId: batchData?.id);
            //         },
            //       ),
            //       isScrollControlled: true,
            //     );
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
            //             child: Assets.icons.delete
            //                 .svg(color: AppColors().dynamicThemeColor, height: 25, width: 25),
            //           ),
            //         ),
            //         Gap(30.w),
            //         Text(
            //           'Clear Expired Product',
            //           style: TextStyles.semiBold(20.sp),
            //         )
            //       ],
            //     ),
            //   ),
            // ),
            Gap(15.h),
          ],
        ),
      ),
    );
  }
}
