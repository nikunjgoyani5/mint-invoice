import '../../../../exports.dart';
import '../../../data/firebase_config.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_app_dialog.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import '../../../utils/animation_strings.dart';
import '../controllers/create_collection_page_controller.dart';

class CreateCollectionPageView extends GetView<CreateCollectionPageController> {
  final String? page;

  const CreateCollectionPageView({super.key, this.page});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<CreateCollectionPageController>(builder: (controller) {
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
            title: Text(
              controller.collectionData != null
                  ? 'Update Collection'
                  : 'Create Collection',
              style:
                  TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            centerTitle: false,
            actions: [
              InkWell(
                onTap: () {
                  Get.dialog(
                    HelpVideoDialog(
                      videoId: firebaseRemoteConfigService
                              .getYouTubeVideoId()
                              .createNewCollection ??
                          youtubePlaceHolderId,
                      subTitleText: 'How to create collection?',
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 20.w, left: 5.w),
                  child: Lottie.asset(
                      AppAnimationJsonString.guidPlayButtonGreen,
                      height: 50.h,
                      width: 50.w),
                ),
              )
            ],
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10) +
                (Platform.isIOS
                    ? const EdgeInsets.only(bottom: 10)
                    : EdgeInsets.zero),
            child: CommonButton(
              widget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    controller.collectionData != null ? 'Update' : 'Create',
                    style: TextStyles.semiBold(18.spMax,
                        fontColor: AppColors.white),
                  ),
                  const Gap(10),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
              onPressed: () {
                if (controller.formKey.currentState!.validate()) {
                  if (controller.collectionData != null) {
                    controller.updateCollection(pl, page ?? '');
                  } else {
                    controller.createCollection(pl, page ?? '');
                  }
                }
              },
            ),
          ),
          body: Form(
            key: controller.formKey,
            child: ListView(
              controller: controller.scrollController,
              padding: EdgeInsets.all(20.sp),
              children: [
                Text('Add Photo', style: TextStyles.semiBold(16.sp)),
                Gap(12.sp),
                CommonTextField(
                  controller: controller.photoEditingController,
                  readOnly: true,
                  onTap: controller.addPhoto,
                  hintText: 'Attach photo',
                  maxLines: 1,
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(
                        child: Assets.icons.attachPhoto.svg(
                            height: 18.sp,
                            width: 18.sp,
                            colorFilter: ColorFilter.mode(
                              AppColors().dynamicThemeColor,
                              BlendMode.srcIn,
                            ))),
                  ),
                ),
                Gap(20.h),
                Text('Collection Name', style: TextStyles.semiBold(16.sp)),
                Gap(12.sp),
                CommonTextField(
                  controller: controller.collectionNameController,
                  focusNode: controller.collectionNameFocusNode,
                  onChanged: (val) {
                    controller.onChangedCollectionName(val);
                  },
                  hintText: 'Collection Name',
                  keyboardType: TextInputType.name,
                  validator: (val) =>
                      controller.validator(val, 'Collection Name'),
                  errorBorderSide: const BorderSide(color: AppColors.red),
                  focusedErrorBorderSide:
                      const BorderSide(color: AppColors.red),
                ),
                Gap(20.h),
                Text('Product List', style: TextStyles.semiBold(16.sp)),
                Gap(12.sp),
                CommonTextField(
                    controller: controller.productListController,
                    hintText: 'Add Product',
                    readOnly: true,
                    onTap: controller.setAddedProducts,
                    suffixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(child: Assets.icons.rightMenu.svg()),
                    ),
                    validator: (val) =>
                        controller.validator(val, 'Product List'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red)),
                Gap(20.h),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => Gap(10.sp),
                  itemCount: controller.selectedProductList.length,
                  itemBuilder: (context, index) => Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.f9f9f9,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(controller.collectionName,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.semiBold(16.sp,
                                            fontColor:
                                                AppColors().dynamicThemeColor)),
                                    Text(
                                        controller.selectedProductList[index]
                                                .title ??
                                            ''.toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.semiBold(16.sp)),
                                    Text(
                                        controller.selectedProductList[index]
                                                .description ??
                                            ''.toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.semiBold(14.sp,
                                            fontColor: AppColors.grey929da9)),
                                  ],
                                ),
                              ),
                              Text(
                                  '${appController.currencySymbolOnly} ${moneyFormatter(controller.selectedProductList[index].sellingPrice)}',
                                  // '${appController.currencySymbolOnly} ${controller.selectedProductList[index].sellingPrice?.toStringAsFixed(2)}',
                                  style: TextStyles.semiBold(16.spMax,
                                      fontColor:
                                          AppColors().dynamicThemeColor)),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 10.w,
                          top: 10.h,
                          child: GestureDetector(
                            onTap: () {
                              controller.removeSelectedProduct(index);
                            },
                            child: Assets.icons.closeRounded.svg(),
                          ),
                        ),
                      ],
                    ),
                  ), /*Slidable(
                    key: const ValueKey(0),
                    endActionPane: ActionPane(
                      extentRatio: 0.25,
                      motion: const BehindMotion(),
                      children: [
                        InkWell(
                          onTap: () {
                            controller.removeSelectedProduct(index);
                          },
                          child: Container(
                            width: 80,
                            decoration: BoxDecoration(
                              color: AppColors().dynamicThemeColor,
                              borderRadius: BorderRadius.horizontal(
                                  right: Radius.circular(10.r)),
                            ),
                            child: Center(
                              child: Container(
                                height: 45.h,
                                width: 45.w,
                                decoration: BoxDecoration(
                                  color: AppColors.white.withOpacity(.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                    child:
                                        Assets.icons.delete.svg(height: 30.h)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.f9f9f9,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(controller.collectionName,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.semiBold(16.sp,
                                              fontColor: AppColors()
                                                  .dynamicThemeColor)),
                                      Text(
                                          controller.selectedProductList[index]
                                                  .title ??
                                              ''.toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.semiBold(16.sp)),
                                      Text(
                                          controller.selectedProductList[index]
                                                  .description ??
                                              ''.toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.semiBold(14.sp,
                                              fontColor: AppColors.grey929da9)),
                                    ],
                                  ),
                                ),
                                Text(
                                    '${appController.currencySymbolOnly} ${moneyFormatter(controller.selectedProductList[index].sellingPrice)}',
                                    // '${appController.currencySymbolOnly} ${controller.selectedProductList[index].sellingPrice?.toStringAsFixed(2)}',
                                    style: TextStyles.semiBold(16.spMax,
                                        fontColor:
                                            AppColors().dynamicThemeColor)),
                              ],
                            ),
                          ),
                          Positioned(
                            right: 10.w,
                            top: 10.h,
                            child: GestureDetector(
                              onTap: () {
                                controller.removeSelectedProduct(index);
                              },
                              child: Assets.icons.closeRounded.svg(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),*/
                ),
                if (controller.selectedProductList.isNotEmpty) Gap(20.sp),
                if (page != 'RapidBill')
                  Row(
                    children: [
                      CustomCheckbox(
                        activeColor: AppColors().dynamicThemeColor,
                        size: 18.sp,
                        value: controller.isSelectForEasyToAccess,
                        onChanged: (value) {
                          controller.isSelectForEasyToAccess = value;
                          controller.update();
                        },
                      ),
                      Gap(10.w),
                      GestureDetector(
                        onTap: () {
                          controller.isSelectForEasyToAccess =
                              !controller.isSelectForEasyToAccess;
                          controller.update();
                        },
                        child: Text(
                          'Add this Collection to Rapid Bill',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      )
                    ],
                  )
              ],
            ),
          ),
        ),
      );
    });
  }
}
