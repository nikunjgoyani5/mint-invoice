

import '../../../../exports.dart';
import '../controllers/service_create_collection_page_controller.dart';

class ServiceCreateCollectionPageView
    extends GetView<ServiceCreateCollectionPageController> {
  const ServiceCreateCollectionPageView({super.key});
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ServiceCreateCollectionPageController>(
        builder: (controller) {
      return GestureDetector(
        onTap: appController.closeKeyboard,
        child: Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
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
                    controller.updateCollection(pl);
                  } else {
                    controller.createCollection(pl);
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
                Text('Service List', style: TextStyles.semiBold(16.sp)),
                Gap(12.sp),
                CommonTextField(
                    controller: controller.serviceListController,
                    hintText: 'Add Service',
                    readOnly: true,
                    onTap: controller.setAddedProducts,
                    suffixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(child: Assets.icons.rightMenu.svg()),
                    ),
                    validator: (val) =>
                        controller.validator('Service List', 'Service List'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red)),
                Gap(20.h),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => Gap(10.sp),
                  itemCount: controller.selectedServiceList.length,
                  physics: const NeverScrollableScrollPhysics(),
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
                                        controller
                                            .selectedServiceList[index].title
                                            .toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.semiBold(16.sp)),
                                    Text(
                                        controller.selectedServiceList[index]
                                                .description ??
                                            '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.semiBold(14.sp,
                                            fontColor: AppColors.grey929da9)),
                                  ],
                                ),
                              ),
                              Text(
                                  '${appController.currencySymbolOnly} ${double.parse(controller.selectedServiceList[index].sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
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
                                          controller
                                              .selectedServiceList[index].title
                                              .toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.semiBold(16.sp)),
                                      Text(
                                          controller.selectedServiceList[index]
                                                  .description ??
                                              '',
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyles.semiBold(14.sp,
                                              fontColor: AppColors.grey929da9)),
                                    ],
                                  ),
                                ),
                                Text(
                                    '${appController.currencySymbolOnly} ${double.parse(controller.selectedServiceList[index].sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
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
              ],
            ),
          ),
        ),
      );
    });
  }
}
