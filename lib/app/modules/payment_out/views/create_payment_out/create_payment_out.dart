import '../../../../../exports.dart';
import '../../../../data/ads_service/ad_label.dart';
import '../../../../data/ads_service/ads_service.dart';
import '../../../../data/models/payment_out_model.dart';
import '../../controllers/payment_out_controller.dart';

class CreatePaymentOutView extends StatefulWidget {
  final PaymentOutData? paymentOutData;
  final String? purchaseName;

  const CreatePaymentOutView({
    super.key,
    this.paymentOutData,
    this.purchaseName,
  });

  @override
  State<CreatePaymentOutView> createState() => _CreatePaymentOutViewState();
}

class _CreatePaymentOutViewState extends State<CreatePaymentOutView> {
  PaymentOutController paymentOutController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // feildData() {
  //   paymentOutController.purchaseNameController.text =
  //       widget.purchaseName ?? '';
  //   paymentOutController.isPurchaseSelected = true;
  //   paymentOutController.setPaymentOutData(widget.paymentOutData);
  // }

  @override
  void initState() {
    // feildData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<PaymentOutController>(initState: (state) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        paymentOutController.purchaseNameController.text =
            widget.purchaseName ?? '';
        paymentOutController.payOutNumber = widget.purchaseName ?? '';
        paymentOutController.isPurchaseSelected = true;
        paymentOutController.setPaymentOutData(widget.paymentOutData, pl);
      });
    }, builder: (controller) {
      return WillPopScope(
        onWillPop: () async {
          await adService.showInterAds(() async {
            await controller.onPressedBackCreatePaymentOut();
          }, AdsLabel.paymentOutIntrestitial);
          return true;
        },
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: Scaffold(
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () async {
                  await adService.showInterAds(() async {
                    await controller.onPressedBackCreatePaymentOut();
                  }, AdsLabel.paymentOutIntrestitial);
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Create Payment Out',
                style: TextStyles.semiBold(22.sp,
                    fontColor: AppColors.blueShade2nd),
              ),
            ),
            bottomNavigationBar:
                GetBuilder<PaymentOutController>(builder: (ctrl) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(20.w),
                    child: CommonButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          if (widget.paymentOutData?.paymentMethods != null) {
                            await adService.showInterAds(() async {
                              await controller.updatePaymentOutData(
                                  pl, widget.paymentOutData?.id ?? '');
                            }, AdsLabel.paymentOutIntrestitial);
                          } else {
                            await adService.showInterAds(() async {
                              await controller.savePaymentOutData(pl);
                            }, AdsLabel.paymentOutIntrestitial);
                          }
                        }
                      },
                      widget: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.paymentOutData?.paymentMethods != null
                                ? 'Generate'
                                : 'Generate',
                            style: TextStyles.semiBold(20.sp,
                                fontColor: AppColors.white),
                          ),
                          Gap(20.h),
                          Assets.icons.nextArrow.svg()
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
            body: Form(
              key: formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: SingleChildScrollView(
                  controller: controller.scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(10.h),
                      Text(
                        'Payment Out Number',
                        style: TextStyles.semiBold(
                          17.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                      Gap(13.h),
                      Container(
                        padding: EdgeInsets.only(left: 20.sp),
                        height: 65.h,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(
                            width: 1,
                            color: const Color(0xffD8DDE3),
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            Text(
                              controller.payOutNumber,
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            ),
                          ],
                        ),
                      ),
                      Gap(20.h),
                      Text(
                        'Business Name',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.sp),
                      CommonTextField(
                        hintText: 'Business Name',
                        controller: controller.businessNameController,
                      ),
                      Gap(20.sp),
                      Text(
                        'Supplier Name',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.h),
                      CommonTextField(
                        hintText: 'Search Supplier Name/Number',
                        onChanged: (p0) {
                          controller.isSupplierSelected = false;
                          controller.update();
                          if (controller.selectedSupplierId != null) {
                            controller.selectedSupplierId = null;
                            controller.supplierNameController.clear();
                          }
                        },
                        readOnly: true,
                        controller: controller.supplierNameController,
                        prefixIcon: SizedBox(
                          height: 18.sp,
                          width: 18.sp,
                          child: Center(
                            child: Assets.icons.person.svg(
                                colorFilter: ColorFilter.mode(
                              AppColors().dynamicThemeColor,
                              BlendMode.srcIn,
                            )),
                          ),
                        ),
                        validator: (val) =>
                            controller.validator(val, 'Supplier'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                        /*suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 20.w),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 64.h,
                                width: 5.w,
                                color: AppColors.white,
                              ),
                              Gap(20.w),
                              GestureDetector(
                                onTap: () {
                                  Get.to(
                                    () => CreateSupplierPageView(
                                      fromAdd: true,
                                      argData: SupplierData(),
                                    ),
                                  );
                                },
                                child: Assets.icons.addFill.svg(),
                              ),
                            ],
                          ),
                        ),*/
                      ),
                      Gap(20.h),
                      Text(
                        'Select Purchase Order',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.h),
                      CommonTextField(
                        hintText: 'Search Purchase Name/Number',
                        onChanged: (p0) {
                          controller.isPurchaseSelected = false;
                          controller.update();
                          if (controller.purchaseId != null) {
                            controller.purchaseId = null;
                            controller.purchaseNameController.clear();
                            controller.selectedSupplierId = null;
                            controller.supplierNameController.clear();
                            controller.amountController.clear();
                          }
                        },
                        readOnly: true,
                        controller: controller.purchaseNameController,
                        validator: (val) =>
                            controller.validator(val, 'Purchase Name'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                        suffixIcon:
                            const Icon(Icons.keyboard_arrow_down_rounded),
                      ),
                      if (controller.purchaseNameController.text.isNotEmpty &&
                          controller.isPurchaseSelected == false)
                        Container(
                          margin: EdgeInsets.only(top: 5.h),
                          decoration: BoxDecoration(
                            color: AppColors.f9f9f9,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: const [
                              BoxShadow(
                                color: AppColors.f9f9f9,
                                spreadRadius: 2,
                                blurRadius: 2,
                              )
                            ],
                          ),
                          child: Container(
                            constraints: const BoxConstraints(maxHeight: 350),
                            child: Scrollbar(
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: controller.filteredPurchase.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return InkWell(
                                    onTap: () {
                                      controller.payOutNumber = controller
                                              .filteredPurchase[index]
                                              .purchaseName ??
                                          '';
                                      controller.selectedSupplierId = controller
                                          .filteredPurchase[index].supplier?.id;
                                      controller.supplierNameController.text =
                                          controller.filteredPurchase[index]
                                                  .supplier?.name ??
                                              '';
                                      controller.amountController.text =
                                          (controller.filteredPurchase[index]
                                                      .total ??
                                                  0)
                                              .toDouble()
                                              .toStringAsFixed(2);
                                      controller.purchaseId =
                                          controller.filteredPurchase[index].id;
                                      controller.purchaseNameController.text =
                                          controller.filteredPurchase[index]
                                                  .purchaseName ??
                                              '';
                                      formKey.currentState!.validate();
                                      controller.isPurchaseSelected = true;
                                      controller.isSupplierSelected = true;
                                      appController.closeKeyboard();
                                      controller.update();
                                    },
                                    child: Container(
                                      margin: EdgeInsets.all(2.sp),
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
                                            child: Assets.icons.person.svg(
                                                height: 20,
                                                width: 20,
                                                colorFilter: ColorFilter.mode(
                                                  AppColors().dynamicThemeColor,
                                                  BlendMode.srcIn,
                                                )),
                                          ),
                                          title: Text(
                                            controller.filteredPurchase[index]
                                                    .purchaseName ??
                                                '',
                                            style: TextStyles.semiBold(16.sp),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      /*if (controller.supplierNameController.text.isNotEmpty &&
                          controller.isSupplierSelected == false)
                        Container(
                          margin: EdgeInsets.symmetric(vertical: 10.h),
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
                              Container(
                                constraints: const BoxConstraints(maxHeight: 350),
                                child: Scrollbar(
                                  child: ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    itemCount: controller.filteredSupplier.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return InkWell(
                                        onTap: () {
                                          controller.selectedSupplierId =
                                              controller
                                                  .filteredSupplier[index].id;
                                          controller.supplierNameController.text =
                                              controller.filteredSupplier[index]
                                                      .name ??
                                                  '';
                                          controller.isSupplierSelected = true;
                                          controller.update();
                                          appController.closeKeyboard();
                                        },
                                        child: Container(
                                          margin: EdgeInsets.all(2.sp),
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
                                                child: Assets.icons.person
                                                    .svg(height: 20, width: 20),
                                              ),
                                              title: Text(
                                                  controller
                                                          .filteredSupplier[index]
                                                          .name ??
                                                      '',
                                                  style:
                                                      TextStyles.semiBold(16.sp)),
                                              subtitle: Text(
                                                  controller
                                                          .filteredSupplier[index]
                                                          .mobileNumber ??
                                                      '',
                                                  style:
                                                      TextStyles.semiBold(16.sp)),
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
                        ),*/
                      Gap(20.sp),
                      Text(
                        'Amount',
                        style: TextStyles.semiBold(
                          17.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                      Gap(13.h),
                      CommonTextField(
                        hintText: 'Enter Amount',
                        controller: controller.amountController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        ],
                        readOnly: true,
                        validator: (val) => controller.validator(val, 'Amount'),
                        errorBorderSide: const BorderSide(color: AppColors.red),
                        focusedErrorBorderSide:
                            const BorderSide(color: AppColors.red),
                      ),
                      Gap(10.h),
                      if (controller.selectedPaymentInfo.isEmpty)
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: controller.openPaymentMethod,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add,
                                  color: AppColors().dynamicThemeColor,
                                  size: 22.sp,
                                ),
                                Text(
                                  'Payment Method',
                                  style: TextStyles.semiBold(
                                    17.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (controller.selectedPaymentInfo.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 5.h),
                          child: InkWell(
                            onTap: controller.openPaymentMethod,
                            child: Container(
                              // height: 60.h,
                              padding: const EdgeInsets.all(15),
                              width: Get.width,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(
                                  width: 1,
                                  color: const Color(0xffD8DDE3),
                                ),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Payment Method:',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Text(
                                    controller.selectedPaymentInfo,
                                    style: TextStyles.medium(16.sp),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      controller.selectedPaymentInfo.isNotEmpty &&
                              controller.selectedPaymentInfo != 'Cash'
                          ? Gap(20.h)
                          : Gap(0.sp),
                      if (controller.selectedPaymentInfo.isNotEmpty &&
                          controller.selectedPaymentInfo != 'Cash')
                        Text(
                          (controller.selectedPaymentInfo.toLowerCase() ==
                                  'cheque')
                              ? 'Cheque Number'
                              : 'Transaction ID',
                          style: TextStyles.semiBold(16.sp),
                        ),
                      controller.selectedPaymentInfo.isNotEmpty
                          ? Gap(12.sp)
                          : Gap(0.sp),
                      if (controller.selectedPaymentInfo.isNotEmpty &&
                          controller.selectedPaymentInfo != 'Cash')
                        CommonTextField(
                          hintText:
                              (controller.selectedPaymentInfo.toLowerCase() ==
                                      'cheque')
                                  ? 'Cheque Number'
                                  : 'Transaction ID',
                          controller: controller.transactionIdController,
                        ),
                      Gap(10.h),
                      Text(
                        'Note',
                        style: TextStyles.semiBold(
                          16.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                      Gap(13.h),
                      CommonTextField(
                        hintText: 'Type Your notes here',
                        controller: controller.noteController,
                        textInputAction: TextInputAction.newline,
                        keyboardType: TextInputType.multiline,
                      ),
                      Gap(20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
