import 'package:flutter/cupertino.dart';

import '../../../../exports.dart';
import '../controllers/product_create_page_controller.dart';
import 'product_create_page_view.dart';

class AdvancedProductBottomsheet extends StatefulWidget {
  const AdvancedProductBottomsheet({super.key});

  @override
  State<AdvancedProductBottomsheet> createState() =>
      _AdvancedProductBottomsheetState();
}

class _AdvancedProductBottomsheetState
    extends State<AdvancedProductBottomsheet> {
  Widget listTileWithSwitch(String title, bool switchValue,
      {Widget? subWidget,
      Widget? trailing,
      void Function(bool)? onChanged,
      bool? isDivider = true}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          minTileHeight: 40.h,
          contentPadding: EdgeInsets.zero,
          title: Text(
            title,
            style: TextStyles.semiBold(
              18.sp,
            ),
          ),
          trailing: trailing ??
              Transform.scale(
                scale: 0.7,
                child: CupertinoSwitch(
                  activeColor: AppColors().dynamicThemeColor,
                  // trackOutlineColor:
                  //      WidgetStatePropertyAll(AppColors.transparent),
                  // activeTrackColor: AppColors().dynamicThemeColor,
                  // inactiveThumbColor: Colors.white,
                  // inactiveTrackColor:  Color(0xff545454),
                  onChanged: onChanged,
                  value: switchValue,
                ),
              ),
        ),
        switchValue
            ? subWidget ?? const SizedBox.shrink()
            : const SizedBox.shrink(),
        (isDivider == true)
            ? const Divider(color: Color(0xffEFF1F3)).paddingOnly(
                top: trailing != null
                    ? 0.h
                    : switchValue
                        ? 10.h
                        : 0.h)
            : const SizedBox.shrink()
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCreatePageController>(builder: (ctrl) {
      return Padding(
        padding: const EdgeInsets.only(top: 50),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                height: 700.h,
                color: AppColors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.only(left: 20.w),
                      height: 55.h,
                      decoration: BoxDecoration(
                          color:
                              AppColors().dynamicThemeColor.withOpacity(0.15)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Advance Details',
                            style: TextStyles.bold(20.sp),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                                width: 60.w,
                                child: CommonButton(
                                    onPressed: () {
                                      ctrl.purchasePriceController.clear();
                                      ctrl.purchaseTaxController.clear();
                                      ctrl.expiryDateController.clear();
                                      ctrl.photoController.clear();
                                      ctrl.skuController.clear();
                                      ctrl.hsnController.clear();
                                      ctrl.isAddPurchasePrice = false;
                                      ctrl.isAddExpiryDate = false;
                                      ctrl.isAddPhoto = false;
                                      ctrl.isAddSKU = false;
                                      ctrl.isAddHSN = false;
                                      ctrl.isAddAttribute = false;
                                      ctrl.update();
                                    },
                                    widget: Text(
                                      'Clear',
                                      style: TextStyles.regular(15.sp,
                                          fontColor: AppColors.white),
                                    ))),
                          ),
                          IconButton.filled(
                            style: const ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                    AppColors.transparent)),
                            onPressed: () {
                              // ctrl.productMethodValue = 0;
                              ctrl.update();
                              Get.back();
                            },
                            icon: Assets.icons.close.svg(),
                          ),
                        ],
                      ),
                    ),
                    Gap(5.h),
                    Expanded(
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              listTileWithSwitch(
                                'Purchase Price',
                                ctrl.isAddPurchasePrice,
                                onChanged: (p0) {
                                  ctrl.isAddPurchasePrice = p0;
                                  ctrl.update();
                                },
                                subWidget: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Gap(10),
                                          CommonTextField(
                                            maxLines: 1,
                                            hintText: 'Purchase Price',
                                            controller:
                                                ctrl.purchasePriceController,
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'^\d*\.?\d*')),
                                            ],
                                            validator: (val) {
                                              if (val!.isNotEmpty &&
                                                  double.parse(val) == 0) {
                                                return 'Price can\'t be 0';
                                              }
                                              return null;
                                            },
                                            errorBorderSide: const BorderSide(
                                                color: AppColors.red),
                                            focusedErrorBorderSide:
                                                const BorderSide(
                                                    color: AppColors.red),
                                            keyboardType: const TextInputType
                                                .numberWithOptions(
                                              signed: true,
                                              decimal: true,
                                            ),
                                            onChanged: (val) {
                                              // controller.onChnagedVal();
                                              ctrl.calculatePurchaseBasePrice(
                                                  ctrl.purchasePriceTaxStatus);
                                            },
                                            radius: BorderRadius.horizontal(
                                                left: Radius.circular(10.r)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(4),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Gap(10),
                                          CommonTextField(
                                            maxLines: 1,
                                            hintText: 'Select Tax',
                                            controller:
                                                ctrl.purchaseTaxController,
                                            keyboardType: TextInputType.name,
                                            onChanged: (val) {
                                              // controller.onChnagedVal();
                                            },
                                            readOnly: true,
                                            onTap: ctrl.selectPurchaseTax,
                                            suffixIcon: SizedBox(
                                                height: 10,
                                                width: 10,
                                                child: Center(
                                                  child: Assets.icons.dropdown2
                                                      .svg(),
                                                )),
                                            validator: (val) => ctrl.validator(
                                                val, 'Purchase Tax'),
                                            errorBorderSide: const BorderSide(
                                                color: AppColors.red),
                                            focusedErrorBorderSide:
                                                const BorderSide(
                                                    color: AppColors.red),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              listTileWithSwitch(
                                'Expiry Date',
                                ctrl.isAddExpiryDate,
                                onChanged: (p0) {
                                  ctrl.isAddExpiryDate = p0;
                                  ctrl.update();
                                },
                                subWidget: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: CommonTextField(
                                    hintText: 'Expiry Date',
                                    controller: ctrl.expiryDateController,
                                    keyboardType: TextInputType.number,
                                    readOnly: true,
                                    onTap: ctrl.pickExpiryDate,
                                    suffixIcon: const Icon(
                                      Icons.calendar_today,
                                      color: AppColors.grey929da9,
                                    ),
                                  ),
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              InkWell(
                                onTap: () {
                                  Get.to(() =>
                                      const ProductSelectCollectionPageView());
                                  ctrl.update();
                                  setState(() {});
                                },
                                child: listTileWithSwitch(
                                  'Collection',
                                  ctrl.collectionController.text.isNotEmpty,
                                  trailing: const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 15,
                                  ),
                                  /*trailing: Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            ctrl.collectionController.text,
                                            style: TextStyles.medium(14.sp),
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 15,
                                          ),
                                        ],
                                      ),
                                    ),*/
                                  subWidget: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Selected Collection : ',
                                        style: TextStyles.semiBold(16.sp),
                                      ),
                                      Expanded(
                                        child: Text(
                                          ctrl.collectionController.text,
                                          style: TextStyles.medium(16.sp),
                                        ),
                                      ),
                                      /* Text(
                                    'Selected Collection: ',
                                    style: TextStyles.semiBold(16.sp),
                                  ),*/
                                    ],
                                  ),
                                ).paddingSymmetric(horizontal: 20.w),
                              ),
                              listTileWithSwitch(
                                'Add Photo',
                                ctrl.isAddPhoto,
                                onChanged: (p0) {
                                  ctrl.isAddPhoto = p0;
                                  ctrl.update();
                                },
                                subWidget: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: CommonTextField(
                                    hintText: 'Attached photo',
                                    controller: ctrl.photoController,
                                    readOnly: true,
                                    maxLines: 1,
                                    onTap: ctrl.addPhotoClicked,
                                    prefixIcon: SizedBox(
                                      height: 16,
                                      width: 16,
                                      child: Center(
                                        child: Assets.icons.attachPhoto.svg(
                                            colorFilter: ColorFilter.mode(
                                          AppColors().dynamicThemeColor,
                                          BlendMode.srcIn,
                                        )),
                                      ),
                                    ),
                                    suffixIcon:
                                        (ctrl.photoController.text.isNotEmpty)
                                            ? IconButton(
                                                onPressed: () {
                                                  ctrl.photoController.clear();
                                                },
                                                iconSize: 22.sp,
                                                icon: const Icon(
                                                  Icons.cancel,
                                                  color: AppColors.red,
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                  ),
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              listTileWithSwitch(
                                'SKU',
                                ctrl.isAddSKU,
                                onChanged: (p0) {
                                  ctrl.isAddSKU = p0;
                                  ctrl.update();
                                },
                                subWidget: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: CommonTextField(
                                    hintText: 'Enter SKU Number',
                                    controller: ctrl.skuController,
                                    keyboardType: TextInputType.text,
                                    onChanged: (val) {
                                      // controller.onChnagedVal();
                                    },
                                  ),
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              listTileWithSwitch(
                                'HSN Code',
                                ctrl.isAddHSN,
                                onChanged: (p0) {
                                  ctrl.isAddHSN = p0;
                                  ctrl.update();
                                },
                                subWidget: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: CommonTextField(
                                    hintText: 'Select/Enter HSN Code ',
                                    controller: ctrl.hsnController,
                                    onChanged: (val) {
                                      // controller.onChnagedVal();
                                    },
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              listTileWithSwitch(
                                'Attributes',
                                ctrl.isAddAttribute,
                                onChanged: (p0) {
                                  if (ctrl.attributesControllerList.isEmpty) {
                                    ctrl.addAttribute();
                                  }
                                  ctrl.isAddAttribute = p0;
                                  ctrl.update();
                                },
                                isDivider: false,
                                subWidget: Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Column(
                                    children: [
                                      ListView.separated(
                                        itemBuilder: (context, index) {
                                          return Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10.sp,
                                                  vertical: 2.sp),
                                              decoration: BoxDecoration(
                                                color: AppColors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10.r),
                                              ),
                                              child: Row(
                                                children: [
                                                  InkWell(
                                                    onTap: () {
                                                      ctrl.attributesControllerList
                                                          .remove(
                                                              ctrl.attributesControllerList[
                                                                  index]);
                                                      ctrl.update();
                                                    },
                                                    child: Assets
                                                        .icons.closeRounded
                                                        .svg(
                                                            height: 20,
                                                            width: 20),
                                                  ),
                                                  Gap(10.w),
                                                  Expanded(
                                                    child: CommonTextField(
                                                      maxLines: 1,
                                                      hintText:
                                                          'Enter Attribute',
                                                      controller: ctrl
                                                          .attributesControllerList[
                                                              index]
                                                          .label,
                                                      focusNode:
                                                          ctrl.attributeFocusNode[
                                                              index],
                                                    ),
                                                  ),
                                                  const Gap(5),
                                                  Expanded(
                                                      child: CommonTextField(
                                                    maxLines: 1,
                                                    hintText: 'Enter Value',
                                                    controller: ctrl
                                                        .attributesControllerList[
                                                            index]
                                                        .value,
                                                  )),
                                                ],
                                              ));
                                        },
                                        separatorBuilder: (context, index) =>
                                            const Gap(10),
                                        itemCount: ctrl
                                            .attributesControllerList.length,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          TextButton.icon(
                                            onPressed: ctrl.addAttribute,
                                            icon: Assets.icons.add.svg(
                                                height: 14.sp,
                                                colorFilter: ColorFilter.mode(
                                                  AppColors().dynamicThemeColor,
                                                  BlendMode.srcIn,
                                                )),
                                            label: Text(
                                              'Add Attribute',
                                              style: TextStyles.semiBold(
                                                16.sp,
                                                fontColor: AppColors()
                                                    .dynamicThemeColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ).paddingSymmetric(horizontal: 20.w),
                              Padding(
                                padding: EdgeInsets.all(15.sp),
                                child: SizedBox(
                                  child: CommonButton(
                                    onPressed: () {
                                      Get.back();
                                    },
                                    color: AppColors.green01B763,
                                    widget: Text(
                                      'Done',
                                      style: TextStyles.medium(18.sp,
                                          fontColor: AppColors.white),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
