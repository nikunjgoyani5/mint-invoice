import '../../../../utils/app_image_viewer.dart';

import '../../../../data/models/all_product_reaponse.dart';
import '../../../../data/models/batch_model.dart';
import '../../controllers/product_list_page_controller.dart';
import 'action_sheet.dart';
import 'create_batch_view.dart';
import '../../../../../exports.dart';

class BatchDetailsView extends StatefulWidget {
  final Product product;

  const BatchDetailsView({super.key, required this.product});

  @override
  State<BatchDetailsView> createState() => _BatchDetailsViewState();
}

class _BatchDetailsViewState extends State<BatchDetailsView> {
  Widget batchView(String batchName, String qty, DateTime expiryDate) {
    return Container(
      // margin: res!.length == res!.last ? EdgeInsets.only(bottom: 75.h) : null,
      padding: EdgeInsets.all(10.sp),
      width: Get.width,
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
      child: Row(
        children: [
          SizedBox(
            height: 65.h,
            width: 65.w,
            // decoration: BoxDecoration(
            //     image: DecorationImage(
            //         image: NetworkImage(widget.product.thumbnail))),
            child:
                AppImageViewer.showNetworkImage(url: widget.product.thumbnail),
          ),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  batchName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(2.h),
                Text(
                  'Unit: $qty',
                  style:
                      TextStyles.medium(14.sp, fontColor: AppColors.grey929da9),
                ),
                Text(
                  DateFormat('d MMMM y').format(expiryDate),
                  style:
                      TextStyles.medium(14.sp, fontColor: AppColors.grey929da9),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  StreamController<BatchModel> streamController =
      StreamController<BatchModel>();

  Stream<BatchModel> get batchDataStream => streamController.stream;

  ProductListPageController controller = Get.find();
  FocusNode batchSearchFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    controller.isBatchSelected = 'Batch';
    streamController.close();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductListPageController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            widget.product.title!,
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            if (!controller.isSearchBatch)
              IconButton(
                onPressed: () {
                  batchSearchFocusNode.requestFocus();
                  controller.isSearchBatch = !controller.isSearchBatch;
                  controller.update();
                },
                icon: Assets.icons.search.svg(),
              ),
          ],
        ),
        floatingActionButton: controller.isBatchSelected == 'Batch'
            ? InkWell(
                child: Assets.images.createNewDarkBtn.svg(),
                onTap: () async {
                  HapticFeedback.selectionClick();
                  await Get.to(() => CreateBatchView(
                        product: widget.product,
                        streamController: streamController,
                        isUpdate: false,
                        page: 'Product',
                      ));
                },
              )
            : const SizedBox.shrink(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: StreamBuilder<BatchModel>(
            stream: batchDataStream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else if (snapshot.hasData) {
                // final res = snapshot.data!.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                        visible: controller.isSearchBatch, child: Gap(15.h)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Visibility(
                        visible: controller.isSearchBatch,
                        child: CommonTextField(
                          hintText: 'Search...',
                          fillColor: AppColors.white,
                          controller: controller.searchController,
                          focusNode: batchSearchFocusNode,
                          prefixIcon: SizedBox(
                            height: 18.sp,
                            width: 18.sp,
                            child: Center(child: Assets.icons.search.svg()),
                          ),
                          onChanged: (newVal) {
                            if (controller.isBatchSelected == 'Batch') {
                              controller.searchBatchName(newVal);
                            } else {
                              controller.searchExpiredProductName(newVal);
                            }
                            if (newVal.isEmpty) {
                              controller.isSearchBatch = false;
                              controller.update();
                            }
                          },
                        ),
                      ),
                    ),
                    Gap(20.h),
                    SizedBox(
                      height: 45.h,
                      child: SingleChildScrollView(
                        controller: controller.batchScrollController,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Gap(20.w),
                            Obx(() => GestureDetector(
                                  onTap: () {
                                    controller.isBatchSelected = 'Batch';
                                    controller.searchController.clear();
                                    controller.searchBatchName('');
                                    controller.update();
                                  },
                                  child: AnimatedContainer(
                                    duration: 200.milliseconds,
                                    height: 35.h,
                                    width: 130.w,
                                    decoration: BoxDecoration(
                                      color:
                                          controller.isBatchSelected == 'Batch'
                                              ? AppColors().dynamicThemeColor
                                              : AppColors.white,
                                      borderRadius: BorderRadius.circular(50.r),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Batch',
                                        style: TextStyles.medium(
                                          16.sp,
                                          fontColor:
                                              controller.isBatchSelected ==
                                                      'Batch'
                                                  ? AppColors.white
                                                  : null,
                                        ),
                                      ),
                                    ),
                                  ),
                                )),
                            Gap(16.sp),
                            Obx(
                              () => GestureDetector(
                                onTap: () {
                                  controller.isBatchSelected = 'Expired';
                                  controller.searchController.clear();
                                  controller.searchExpiredProductName('');
                                  controller.update();
                                },
                                child: AnimatedContainer(
                                  duration: 200.milliseconds,
                                  height: 35.h,
                                  width: 130.w,
                                  decoration: BoxDecoration(
                                    color:
                                        controller.isBatchSelected == 'Expired'
                                            ? AppColors().dynamicThemeColor
                                            : AppColors.white,
                                    borderRadius: BorderRadius.circular(50.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Expired',
                                      style: TextStyles.medium(
                                        16.sp,
                                        fontColor: controller.isBatchSelected ==
                                                'Expired'
                                            ? AppColors.white
                                            : null,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Gap(20.w),
                          ],
                        ),
                      ),
                    ),
                    Gap(20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Row(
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
                        ],
                      ),
                    ),
                    Gap(20.h),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: controller.isBatchSelected == 'Batch'
                            ? controller.activeBatchList.isEmpty
                                ? Center(
                                    child: Text(
                                      'No batch available',
                                      style: TextStyles.semiBold(16.sp),
                                    ),
                                  )
                                : ListView.separated(
                                    separatorBuilder: (context, index) =>
                                        Gap(10.h),
                                    shrinkWrap: true,
                                    itemCount:
                                        controller.activeBatchList.length,
                                    itemBuilder: (context, i) {
                                      BatchData batchData =
                                          controller.activeBatchList[i];
                                      return GestureDetector(
                                        onLongPress: () {
                                          Get.bottomSheet(
                                            BatchActionSheet(
                                              product: widget.product,
                                              batchData: batchData,
                                              streamController:
                                                  streamController,
                                            ),
                                            isScrollControlled: true,
                                          );
                                        },
                                        child: batchView(
                                          batchData.name!,
                                          '${batchData.quantity?.abs()}',
                                          batchData.expireDate ??
                                              DateTime.now(),
                                        ),
                                      );
                                    },
                                  )
                            : controller.expiredBatchList.isEmpty
                                ? Center(
                                    child: Text(
                                      'No Expire Available',
                                      style: TextStyles.semiBold(16.sp),
                                    ),
                                  )
                                : ListView.separated(
                                    separatorBuilder: (context, index) =>
                                        Gap(10.h),
                                    shrinkWrap: true,
                                    itemCount:
                                        controller.expiredBatchList.length,
                                    itemBuilder: (context, i) {
                                      BatchData expiredData =
                                          controller.expiredBatchList[i];
                                      return GestureDetector(
                                        onLongPress: () {
                                          Get.bottomSheet(
                                            BatchActionSheet(
                                              product: widget.product,
                                              batchData: expiredData,
                                            ),
                                            isScrollControlled: true,
                                          );
                                        },
                                        child: batchView(
                                          expiredData.name!,
                                          '${expiredData.quantity?.abs()}',
                                          expiredData.expireDate!,
                                        ),
                                      );
                                    },
                                  ),
                      ),
                    ),
                  ],
                );
              } else {
                controller.getAllProductWiseBatch(
                    widget.product, streamController);
                return const Center(
                    child: SizedBox(
                        height: 40,
                        width: 40,
                        child: CircularProgressIndicator()));
              }
            }),
      );
    });
  }
}
