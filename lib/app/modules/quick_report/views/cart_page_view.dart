import 'package:dropdown_button2/dropdown_button2.dart';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../service/money_formatter.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../utils/app_image_viewer.dart';
import '../../product_list_page/views/product_quantity_sheet.dart';
import '../controllers/quick_report_controller.dart';
import 'widget/waiter_and_table_name_bottomsheet.dart';

class CartPageView extends GetView<QuickReportController> {
  const CartPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<QuickReportController>(initState: (state) async {
      if (Platform.isAndroid) {
        await controller.checkNearbyDevicePermission();
        await controller.checkBluetoothStatus();
      }
    }, builder: (controller) {
      return WillPopScope(
        onWillPop: () => controller.onPressedCartBack(),
        child: GestureDetector(
          onTap: appController.closeKeyboard,
          child: Scaffold(
            backgroundColor: AppColors.webBg,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: controller.onPressedCartBack,
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Cart',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10.sp),
              child: CommonButton(
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Save & Print',
                        style: TextStyles.semiBold(20.sp,
                            fontColor: AppColors.white),
                      ),
                      Gap(20.h),
                      Assets.icons.nextArrow.svg()
                    ],
                  ),
                  onPressed: () async {
                    if (Platform.isIOS) {
                      controller.createQuickBill(context, pl);
                    } else {
                      if (!controller.isBluetoothOn) {
                        await controller.checkBluetoothStatus();
                      } else {
                        if (controller.isNearByDevicePermissionGranted &&
                            controller.isBluetoothPermissionGranted) {
                          controller.createQuickBill(context, pl);
                        } else {
                          await controller.checkNearbyDevicePermission().then(
                            (value) {
                              if (controller.isNearByDevicePermissionGranted &&
                                  controller.isBluetoothPermissionGranted) {
                                controller.createQuickBill(context, pl);
                              }
                            },
                          );
                        }
                      }
                    }
                  }),
            ),
            body: ListView(
              controller: controller.scrollController,
              children: [
                Gap(10.h),
                ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 10.h),
                        decoration: const BoxDecoration(color: AppColors.white),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 70.h,
                              width: 70.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: AppImageViewer.showNetworkImage(
                                  url: controller
                                      .cartProductList[index].thumbnail,
                                  placeholder: Image.asset(
                                    Assets.icons.productTest.path,
                                  ),
                                ),
                              ),
                            ),
                            Gap(10.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.cartProductList[index].title ??
                                        '',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.semiBold(18.sp,
                                        fontColor: AppColors.black),
                                  ),
                                  Text(
                                    '${appController.currencySymbol} ${moneyFormatter(double.parse(controller.cartProductList[index].sellingPrice?.toString() ?? '0'))}',
                                    // '${appController.currencySymbol} ${double.parse(controller.cartProductList[index].sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.medium(16.sp,
                                        fontColor: AppColors.black),
                                  ),
                                ],
                              ),
                            ),
                            // const Spacer(),
                            QtyButton(
                              width: 120.w,
                              height: 35.h,
                              svgRemove: (controller.cartProductList[index]
                                          .selectedQuantity ==
                                      1)
                                  ? Assets.icons.delete.svg()
                                  : Assets.icons.remove.svg(height: 5),
                              onQtyTap: () {
                                Get.bottomSheet(
                                  ProductQuantitySheet(
                                    page: 'Quick Report',
                                    index: index,
                                    product: controller.cartProductList[index],
                                    onDone: (ctrl) {
                                      int quantity = int.parse(ctrl.text);
                                      // if (quantity >
                                      //     (controller.cartProductList[index]
                                      //             .quantity ??
                                      //         0)) {
                                      //   showSnackBar(
                                      //     title: 'Product',
                                      //     message:
                                      //         'Add batch to select more quantity',
                                      //     bgColor: AppColors.red,
                                      //   );
                                      // } else {
                                      for (var element
                                          in controller.collectionList) {
                                        for (var productss
                                            in element.products!) {
                                          if (productss.id ==
                                              controller
                                                  .cartProductList[index].id) {
                                            productss.selectedQuantity =
                                                quantity;
                                          }
                                        }
                                        // }
                                        if (quantity == 0) {
                                          controller.cartProductList
                                              .removeWhere((val) =>
                                                  val.id ==
                                                  controller
                                                      .cartProductList[index]
                                                      .id);
                                          controller.update();
                                        } else {
                                          controller.cartProductList[index]
                                              .selectedQuantity = quantity;
                                          controller.update();
                                        }
                                        controller.calculation();
                                      }
                                    },
                                  ),
                                );
                              },
                              initialValue: controller
                                  .cartProductList[index].selectedQuantity!
                                  .toInt(),
                              onQtyChanged: (val, totalQty) {
                                for (var element in controller.collectionList) {
                                  for (var productss in element.products!) {
                                    if (productss.id ==
                                        controller.cartProductList[index].id) {
                                      productss.selectedQuantity = val;
                                    }
                                  }
                                }
                                if (val == 0) {
                                  controller.cartProductList.removeWhere(
                                      (val) =>
                                          val.id ==
                                          controller.cartProductList[index].id);
                                  controller.update();
                                } else {
                                  controller.cartProductList[index]
                                      .selectedQuantity = val;
                                  controller.update();
                                }
                                controller.calculation();
                              },
                            )
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => Gap(10.h),
                    itemCount: controller.cartProductList.length),
                Gap(10.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'SUBTOTAL : ${appController.currencySymbol} ${moneyFormatter(controller.totalSubTotal)}',
                      // 'SUBTOTAL : ${appController.currencySymbol} ${controller.totalSubTotal.toStringAsFixed(2)}',
                      style: TextStyles.semiBold(16.sp),
                    ),
                  ),
                ),
                Visibility(
                  visible: !controller.isParcelTypeSelected,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: Text(
                          'Waiter Name',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      ),
                      Gap(12.sp),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: CommonTextField(
                          fillColor: AppColors.white,
                          controller: controller.waiterNameController,
                          hintText: 'Waiter name',
                          onTap: () {
                            controller.isWaiterListShow =
                                !controller.isWaiterListShow;
                            controller.update();
                          },
                          onChanged: (p0) {
                            controller.isWaiterListShow = false;
                            controller.update();
                            if (controller.isSelectedWaiterName != '') {
                              controller.isSelectedWaiterName = '';
                              controller.waiterNameController.clear();
                            }
                          },
                        ),
                      ),
                      if (controller.isWaiterListShow == false)
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 10.h),
                          decoration: BoxDecoration(
                              color: AppColors.f9f9f9,
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: const [
                                BoxShadow(
                                    color: AppColors.f9f9f9,
                                    spreadRadius: 2,
                                    blurRadius: 2)
                              ]),
                          child: Column(
                            children: [
                              InkWell(
                                onTap: controller.filteredWaiterList.isEmpty
                                    ? () async {
                                        await Get.bottomSheet(
                                          const WaiterNameBottomsheet(),
                                          isScrollControlled: true,
                                        );
                                      }
                                    : null,
                                child: Container(
                                  height: 50,
                                  width: Get.width,
                                  padding: const EdgeInsets.all(10),
                                  margin: EdgeInsets.only(bottom: 2.sp),
                                  decoration: BoxDecoration(
                                    color: controller.filteredWaiterList.isEmpty
                                        ? AppColors()
                                            .dynamicThemeColor
                                            .withOpacity(.1)
                                        : AppColors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10.r),
                                      topRight: Radius.circular(10.r),
                                      bottomLeft:
                                          controller.filteredWaiterList.isEmpty
                                              ? Radius.circular(10.r)
                                              : Radius.circular(0.r),
                                      bottomRight:
                                          controller.filteredWaiterList.isEmpty
                                              ? Radius.circular(10.r)
                                              : Radius.circular(0.r),
                                    ),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      children: [
                                        Assets.icons.personAdd
                                            .svg(height: 20, width: 20),
                                        const Gap(10),
                                        Expanded(
                                          child: Text(
                                            'Add details for ${controller.waiterNameController.text}',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor: controller
                                                        .filteredWaiterList
                                                        .isEmpty
                                                    ? AppColors()
                                                        .dynamicThemeColor
                                                    : AppColors.blueShade2nd),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Gap(10.h)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                constraints:
                                    const BoxConstraints(maxHeight: 200),
                                child: Scrollbar(
                                  child: ListView.separated(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    separatorBuilder:
                                        (BuildContext context, int index) =>
                                            Gap(1.sp),
                                    itemCount:
                                        controller.filteredWaiterList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return InkWell(
                                        onLongPress: () {
                                          Get.bottomSheet(
                                            WaiterAndTableDeleteBottomSheet(
                                              id: controller
                                                  .filteredWaiterList[index]
                                                  .id!,
                                              page: 'Waiter',
                                            ),
                                            isScrollControlled: true,
                                          );
                                        },
                                        onTap: () {
                                          controller.isSelectedWaiterName =
                                              controller
                                                  .filteredWaiterList[index]
                                                  .name;
                                          controller.waiterNameController.text =
                                              controller
                                                      .filteredWaiterList[index]
                                                      .name ??
                                                  '';
                                          controller.isWaiterListShow = true;
                                          appController.closeKeyboard();
                                        },
                                        child: Container(
                                          // margin: EdgeInsets.all(2.sp),
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(10),
                                          decoration: const BoxDecoration(
                                              color: AppColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColors.f9f9f9,
                                                  spreadRadius: 2,
                                                  blurRadius: 2,
                                                )
                                              ]),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: ListTile(
                                              minTileHeight: 30,
                                              minVerticalPadding: 0.0,
                                              contentPadding: EdgeInsets.zero,
                                              leading: CircleAvatar(
                                                radius: 20.r,
                                                backgroundColor:
                                                    getRandomColor(),
                                                child: Text(
                                                  appController.getFirstLetter(
                                                    controller
                                                        .filteredWaiterList[
                                                            index]
                                                        .name!,
                                                  ),
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors.white,
                                                  ),
                                                ),
                                                // child: Assets.icons.person
                                                //     .svg(height: 20, width: 20),
                                              ),
                                              title: Text(
                                                controller
                                                    .filteredWaiterList[index]
                                                    .name!,
                                                style: TextStyles.semiBold(
                                                  18.sp,
                                                  fontColor: AppColors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Gap(20.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: Text(
                          'Table Number',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      ),
                      Gap(12.sp),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.sp),
                        child: CommonTextField(
                          fillColor: AppColors.white,
                          controller: controller.tableNumberController,
                          hintText: 'Table number',
                          onTap: () {
                            controller.isTableListShow =
                                !controller.isTableListShow;
                            controller.update();
                          },
                          onChanged: (p0) {
                            controller.isTableListShow = false;
                            controller.update();
                            if (controller.isSelectedTableNumber != '') {
                              controller.isSelectedTableNumber = '';
                              controller.tableNumberController.clear();
                            }
                          },
                        ),
                      ),
                      if (controller.isTableListShow == false)
                        Container(
                          margin: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 10.h),
                          decoration: BoxDecoration(
                              color: AppColors.f9f9f9,
                              borderRadius: BorderRadius.circular(10.r),
                              boxShadow: const [
                                BoxShadow(
                                    color: AppColors.f9f9f9,
                                    spreadRadius: 2,
                                    blurRadius: 2)
                              ]),
                          child: Column(
                            children: [
                              InkWell(
                                onTap: controller.filteredTableList.isEmpty
                                    ? () async {
                                        Get.bottomSheet(
                                          const TableNumberBottomsheet(),
                                          isScrollControlled: true,
                                        );
                                      }
                                    : null,
                                child: Container(
                                  height: 50,
                                  width: Get.width,
                                  padding: const EdgeInsets.all(10),
                                  margin: EdgeInsets.only(bottom: 2.sp),
                                  decoration: BoxDecoration(
                                    color: controller.filteredTableList.isEmpty
                                        ? AppColors()
                                            .dynamicThemeColor
                                            .withOpacity(.1)
                                        : AppColors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(10.r),
                                      topRight: Radius.circular(10.r),
                                      bottomLeft:
                                          controller.filteredTableList.isEmpty
                                              ? Radius.circular(10.r)
                                              : Radius.circular(0.r),
                                      bottomRight:
                                          controller.filteredTableList.isEmpty
                                              ? Radius.circular(10.r)
                                              : Radius.circular(0.r),
                                    ),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      children: [
                                        Assets.icons.personAdd
                                            .svg(height: 20, width: 20),
                                        const Gap(10),
                                        Expanded(
                                          child: Text(
                                            'Add details for ${controller.tableNumberController.text}',
                                            style: TextStyles.semiBold(16.sp,
                                                fontColor: controller
                                                        .filteredTableList
                                                        .isEmpty
                                                    ? AppColors()
                                                        .dynamicThemeColor
                                                    : AppColors.blueShade2nd),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Gap(10.h)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                constraints:
                                    const BoxConstraints(maxHeight: 200),
                                child: Scrollbar(
                                  child: ListView.separated(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    separatorBuilder:
                                        (BuildContext context, int index) =>
                                            Gap(1.sp),
                                    itemCount:
                                        controller.filteredTableList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return InkWell(
                                        onLongPress: () {
                                          Get.bottomSheet(
                                            WaiterAndTableDeleteBottomSheet(
                                              id: controller
                                                  .filteredTableList[index].id!,
                                              page: 'Table',
                                            ),
                                            isScrollControlled: true,
                                          );
                                        },
                                        onTap: () {
                                          controller.isSelectedTableNumber =
                                              controller
                                                  .filteredTableList[index]
                                                  .name;
                                          controller.tableNumberController
                                              .text = controller
                                                  .filteredTableList[index]
                                                  .name ??
                                              '';
                                          controller.isTableListShow = true;
                                          appController.closeKeyboard();
                                        },
                                        child: Container(
                                          // margin: EdgeInsets.all(2.sp),
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(10),
                                          decoration: const BoxDecoration(
                                              color: AppColors.white,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColors.f9f9f9,
                                                  spreadRadius: 2,
                                                  blurRadius: 2,
                                                )
                                              ]),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: ListTile(
                                              minTileHeight: 40,
                                              minVerticalPadding: 0.0,
                                              contentPadding: EdgeInsets.zero,
                                              leading: CircleAvatar(
                                                radius: 20.r,
                                                backgroundColor:
                                                    getRandomColor(),
                                                child: Text(
                                                  appController.getFirstLetter(
                                                    controller
                                                        .filteredTableList[
                                                            index]
                                                        .name!,
                                                  ),
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors.white,
                                                  ),
                                                ),
                                                // child: Assets.icons.person
                                                //     .svg(height: 20, width: 20),
                                              ),
                                              title: Text(
                                                controller
                                                    .filteredTableList[index]
                                                    .name!,
                                                style: TextStyles.semiBold(
                                                  18.sp,
                                                  fontColor: AppColors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Gap(20.h),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Text(
                    'Payment Method',
                    style: TextStyles.semiBold(16.sp),
                  ),
                ),
                Gap(12.sp),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile(
                        value: 'Cash',
                        visualDensity: VisualDensity.compact,
                        activeColor: AppColors().dynamicThemeColor,
                        groupValue: controller.selectedPaymentMethod,
                        onChanged: (val) {
                          controller.selectedPaymentMethod = val!;
                          controller.update();
                        },
                        title: Text(
                          'Cash',
                          style: TextStyles.medium(18.sp),
                        ),
                      ),
                    ),
                    Expanded(
                      child: RadioListTile(
                        value: 'Online',
                        visualDensity: VisualDensity.compact,
                        activeColor: AppColors().dynamicThemeColor,
                        groupValue: controller.selectedPaymentMethod,
                        onChanged: (val) {
                          controller.selectedPaymentMethod = val!;
                          controller.update();
                        },
                        title: Text(
                          'Online',
                          style: TextStyles.medium(18.sp),
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(20.h),
                Text(
                  'Discount:',
                  style: TextStyles.semiBold(16.sp),
                ).paddingSymmetric(horizontal: 20.w),
                Gap(12.h),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextField(
                        fillColor: AppColors.white,
                        controller: controller.discountController,
                        readOnly: false,
                        onTap: () {},
                        hintText: DiscountWith.inAmount ==
                                controller.selectedDiscountType
                            ? 'Enter Amount'
                            : 'Enter Percentage',
                        keyboardType: const TextInputType.numberWithOptions(),
                        inputFormatters: [
                          TwoDecimalInputFormatter(),
                        ],
                        onChanged: (value) {
                          log('value is here :- $value');
                          controller.onChangedDiscountValue(value);
                        },
                        suffixIcon: DropdownButtonHideUnderline(
                          child: DropdownButton2<DiscountWith>(
                            style: TextStyles.medium(14.sp,
                                fontColor: AppColors.black),
                            isExpanded: true,
                            hint: Text(
                              controller.selectedDiscountType.name,
                              style: TextStyles.medium(14.sp,
                                  fontColor: AppColors.black),
                            ),
                            items: controller.discountWithWithoutList
                                .map((DiscountWith item) =>
                                    DropdownMenuItem<DiscountWith>(
                                      value: item,
                                      child: Text(item.name,
                                          style: TextStyles.medium(15.sp,
                                              fontColor: AppColors.black)),
                                    ))
                                .toList(),
                            value: controller.selectedDiscountType,
                            onChanged: (value) {
                              if (value != controller.selectedDiscountType) {
                                controller.totalDiscount = 0.0;
                                controller.discountController.clear();
                                controller.selectedDiscountType =
                                    value ?? DiscountWith.inAmount;
                              }
                              controller.onChangedDiscountValue('0');
                              controller.update();
                            },
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 400.h,
                              width: 150.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                      color: AppColors.black.withOpacity(0.05),
                                      blurRadius: 5.4,
                                      offset: const Offset(-4, 6),
                                      spreadRadius: 0)
                                ],
                              ),
                              elevation: 1,
                              useRootNavigator: true,
                              scrollbarTheme: const ScrollbarThemeData(
                                  radius: Radius.circular(40)),
                            ),
                            buttonStyleData: ButtonStyleData(
                              height: 55.h,
                              width: 100.w,
                              padding: const EdgeInsets.only(left: 7),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(10.r),
                                      bottomRight: Radius.circular(10.r))),
                            ),
                            iconStyleData: IconStyleData(
                              icon: Assets.icons.downMenu.svg(
                                  height: 14.sp,
                                  width: 14.sp,
                                  color: AppColors.blueShade2nd),
                            ),
                            menuItemStyleData: MenuItemStyleData(height: 40.h),
                          ),
                        ),
                      ),
                    ),

                    // InkWell(
                    //   onTap: controller.changeDiscountType,
                    //   child: Container(
                    //     height: 55,
                    //     width: 100,
                    //     decoration: BoxDecoration(
                    //       color: AppColors.white,
                    //       borderRadius: BorderRadius.circular(10.r),
                    //     ),
                    //     padding: EdgeInsets.symmetric(horizontal: 5.w),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         Expanded(
                    //           child: Text(
                    //             controller.selectedDiscountType.name,
                    //             overflow: TextOverflow.ellipsis,
                    //             textAlign: TextAlign.center,
                    //             style: TextStyles.bold(14.sp),
                    //           ),
                    //         ),
                    //         Gap(8.sp),
                    //         Assets.icons.downMenu.svg(
                    //             width: 11,
                    //             colorFilter: const ColorFilter.mode(
                    //               AppColors.blueShade2nd,
                    //               BlendMode.srcIn,
                    //             ))
                    //       ],
                    //     ),
                    //   ),
                    // )
                  ],
                ).paddingSymmetric(horizontal: 20.w),
                Gap(20.h),
                Text(
                  'Tax Rate in Percentage',
                  style: TextStyles.semiBold(16.sp),
                ).paddingSymmetric(horizontal: 20.w),
                Gap(12.sp),
                CommonTextField(
                  fillColor: AppColors.white,
                  hintText: 'Select Tax',
                  controller: controller.taxController,
                  keyboardType: TextInputType.name,
                  onChanged: (val) {},
                  readOnly: true,
                  onTap: controller.selectTax,
                  suffixIcon: SizedBox(
                      height: 15,
                      width: 15,
                      child: Center(
                        child: Assets.icons.downMenu.svg(
                            width: 14.sp,
                            colorFilter: const ColorFilter.mode(
                              AppColors.blueShade2nd,
                              BlendMode.srcIn,
                            )),
                      )),
                ).paddingSymmetric(horizontal: 20.w),
                Gap(20.h),
                Text(
                  'Description',
                  style: TextStyles.semiBold(16.sp),
                ).paddingSymmetric(horizontal: 20.w),
                Gap(12.h),
                CommonTextField(
                  fillColor: AppColors.white,
                  hintText: 'Description',
                  controller: controller.descriptionController,
                  maxLines: 3,
                  onChanged: (p0) {},
                ).paddingSymmetric(horizontal: 20.w),
                Gap(20.h),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.sp),
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10.sp),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'SUBTOTAL',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Text(
                            '${appController.currencySymbol} ${moneyFormatter(controller.totalSubTotal)}',
                            // '${appController.currencySymbol} ${controller.totalSubTotal.toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp),
                          )
                        ],
                      ),
                      Gap(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'CGST',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Text(
                            '${appController.currencySymbol} ${moneyFormatter(controller.totalCGST)}',
                            // '${appController.currencySymbol} ${controller.totalCGST.toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp),
                          )
                        ],
                      ),
                      Gap(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'SGST',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Text(
                            '${appController.currencySymbol} ${moneyFormatter(controller.totalSGST)}',
                            // '${appController.currencySymbol} ${controller.totalSGST.toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp),
                          )
                        ],
                      ),
                      Gap(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'DISCOUNT',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Text(
                            '${appController.currencySymbol} ${moneyFormatter(controller.totalDiscount)}',
                            // '${appController.currencySymbol} ${controller.totalDiscount.toStringAsFixed(2)}',
                            style: TextStyles.semiBold(16.sp),
                          )
                        ],
                      ),
                      Gap(10.h),
                      const Divider(color: AppColors.webBg),
                      Gap(10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'GRAND TOTAL',
                            style: TextStyles.semiBold(18.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                          Text(
                            '${appController.currencySymbol} ${moneyFormatter(controller.finalGrandTotal)}',
                            // '${appController.currencySymbol} ${controller.finalGrandTotal.toStringAsFixed(2)}',
                            style: TextStyles.semiBold(18.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(10.h),
              ],
            ),
          ),
        ),
      );
    });
  }
}
