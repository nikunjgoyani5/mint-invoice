import 'service_create_page_view.dart';

import '../../product_create_page/controllers/product_create_page_controller.dart';
import 'package:flutter/cupertino.dart';
import '../../../../exports.dart';
import '../controllers/service_create_page_controller.dart';

class AdvancedServiceBottomsheet extends StatefulWidget {
  const AdvancedServiceBottomsheet({super.key});

  @override
  State<AdvancedServiceBottomsheet> createState() =>
      _AdvancedServiceBottomsheetState();
}

class _AdvancedServiceBottomsheetState
    extends State<AdvancedServiceBottomsheet> {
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
                  //     const WidgetStatePropertyAll(AppColors.transparent),
                  // activeTrackColor: AppColors().dynamicThemeColor,
                  // inactiveThumbColor: Colors.white,
                  // inactiveTrackColor: const Color(0xff545454),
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
    return GetBuilder<ServiceCreatePageController>(builder: (ctrl) {
      return Padding(
        padding: const EdgeInsets.only(top: 50),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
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
                          IconButton.filled(
                            style: const ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                    AppColors.transparent)),
                            onPressed: () {
                              ctrl.productMethodValue = 0;
                              ctrl.update();
                              Get.back();
                            },
                            icon: Assets.icons.close.svg(),
                          ),
                        ],
                      ),
                    ),
                    Gap(5.h),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Gap(10),
                                CommonTextField(
                                  maxLines: 1,
                                  hintText: 'Purchase Price',
                                  controller: ctrl.purchasePriceController,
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
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    signed: true,
                                    decimal: true,
                                  ),
                                  onChanged: (val) {
                                    ctrl.calculatePurchaseBasePrice(
                                        TaxWith.withTax);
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Gap(10),
                                CommonTextField(
                                  maxLines: 1,
                                  hintText: 'Select Tax',
                                  controller: ctrl.purchaseTaxController,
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
                                        child: Assets.icons.dropdown2.svg(),
                                      )),
                                  validator: (val) =>
                                      ctrl.validator(val, 'Purchase Tax'),
                                  errorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                  focusedErrorBorderSide:
                                      const BorderSide(color: AppColors.red),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).paddingSymmetric(horizontal: 20.w),
                    InkWell(
                      onTap: () {
                        Get.to(
                          () => const ServiceSelectCollectionPageView(),
                        );
                      },
                      child: listTileWithSwitch(
                        'Collection',
                        ctrl.collectionController.text.isNotEmpty,
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 15,
                        ),
                        /* trailing: Padding(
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
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                          suffixIcon: (ctrl.photoController.text.isNotEmpty)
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
                  ],
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
