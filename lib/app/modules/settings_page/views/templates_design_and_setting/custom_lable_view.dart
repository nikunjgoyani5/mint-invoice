part of '../settings_page_view.dart';

class CustomLableView extends GetView<SettingsPageController> {
  const CustomLableView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Custom Labels',
          style:
              TextStyles.semiBold(20.spMax, fontColor: AppColors.blueShade2nd),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
        child: CommonButton(
            onPressed: null,
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Done',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
                Gap(20.h),
                Assets.icons.nextArrow.svg()
              ],
            )),
      ),
      body: Center(
        child: SingleChildScrollView(
          controller: controller.scrollController,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Gap(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.sp),
                child: Text(
                  'Languages',
                  style: TextStyles.bold(17.sp),
                ),
              ),
              Gap(13.h),
              CommonDropDownWidget(
                  displayText: 'EN',
                  isOpenDropDown: false,
                  widget: Container(
                    constraints: const BoxConstraints(
                      minHeight: 100,
                      maxHeight: 250,
                    ),
                    padding: EdgeInsets.all(5.sp),
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.blueShade2nd.withOpacity(0.1),
                            blurRadius: 2.0,
                            spreadRadius: 1.0,
                            offset: const Offset(0.0, 2.0),
                          ),
                        ]),
                    child: Scrollbar(
                      interactive: true,
                      thickness: 5,
                      thumbVisibility: true,
                      scrollbarOrientation: ScrollbarOrientation.right,
                      child: SingleChildScrollView(
                        child: Column(
                            children: List.generate(
                                controller.invoiceColorsList.length,
                                (i) => GestureDetector(
                                    onTap: () {
                                      controller.selectedColor = controller
                                          .invoiceColorsList[i]
                                          .toString();
                                      controller.update();
                                    },
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        radius: 20.r,
                                        backgroundColor:
                                            controller.invoiceColorsList[i],
                                        child: (controller.invoiceColorsList[i]
                                                    .toString() !=
                                                controller.selectedColor)
                                            ? null
                                            : Assets.icons.checkTick
                                                .svg(color: AppColors.white),
                                      ),
                                      title: Text(
                                        'Dummy Text',
                                        style: TextStyles.semiBold(16.sp),
                                      ),
                                    )))),
                      ),
                    ),
                  )),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Invoice',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Invoice',
                            controller: controller.customLblInvoiceController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Estimate',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Estimate',
                            controller: controller.customLblEstimateController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase Order',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Purchase order',
                            controller:
                                controller.customLblPurchaseOrderController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery Note',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Delivery note',
                            controller:
                                controller.customLblDeliveryNoteController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase Return',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Purchase Return',
                            controller:
                                controller.customLblPurchaseReturnNumController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase List',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Purchase List',
                            controller:
                                controller.customLblPurchaseListController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Out',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Payment Out',
                            controller:
                                controller.customLblPaymentOutController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Invoice No.',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Invoice No.',
                            controller:
                                controller.customLblInvoiceNumController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Estimate No',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Estimate No',
                            controller:
                                controller.customLblEstimateNumController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase Order No',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Purchase Order No',
                            controller:
                                controller.customLblPurchaseOrderNumController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase Return No',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Purchase Return No',
                            controller:
                                controller.customLblPurchaseReturnNumController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Out No',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Payment Out No',
                            controller:
                                controller.customLblPaymentOutNumController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery Note No.',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Delivery Note No.',
                            controller:
                                controller.customLblDeliveryNumController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Purchase List No',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Purchase List No',
                            controller:
                                controller.customLblPurchaseListNumController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Due Date',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Due Date',
                            controller: controller.customLblDueDateController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Method',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Payment Method',
                            controller:
                                controller.customLblPaymentMethodController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Description',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Description',
                            controller:
                                controller.customLblDescriptionController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quantity',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Quantity',
                            controller: controller.customLblQuintityController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Unit Price',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,
                            hintText: 'Enter Unit Price',
                            controller: controller.customLblUnitPriceController,
                          ),
                        ],
                      ),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            /// NEEL
                            'Signature',

                            /// ORIGINAL
                            // 'Issued By, Signature',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                            maxLines: 1,

                            /// NEEL
                            hintText: 'Enter signature',

                            /// ORIGINAL
                            // hintText: 'Issued by, signature',
                            controller: controller.customLblSignatureController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
