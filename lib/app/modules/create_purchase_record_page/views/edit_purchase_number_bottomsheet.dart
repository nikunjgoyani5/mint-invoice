part of 'create_purchase_record_page_view.dart';

class EditDeliveryNumberBottomPageView
    extends GetView<CreatePurchaseRecordPageController> {
  const EditDeliveryNumberBottomPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreatePurchaseRecordPageController>(
      builder: (controller) => SingleChildScrollView(
        controller: controller.scrollController,
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: CommonBottomSheet(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Purchase Date & Number',
                    style:
                        TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                  ),
                  Gap(12.h),
                  Text(
                    'Purchase date',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    controller: controller.purchaseDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickPurchaseDate,
                    suffixIcon: const Icon(Icons.calendar_today,
                        color: AppColors.grey929da9),
                  ),
                  Gap(12.h),
                  Text(
                    'Due Date',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    controller: controller.dueDateController,
                    hintText: 'Select Date',
                    readOnly: true,
                    onTap: controller.pickDueDate,
                    suffixIcon: const Icon(Icons.calendar_today,
                        color: AppColors.grey929da9),
                  ),
                  if (controller.dueDate != null)
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: controller.removeDueDate,
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          icon: const Icon(
                            Icons.cancel_rounded,
                            color: AppColors.green,
                          ),
                          label: Text('Remove Due Date',
                              style: TextStyles.semiBold(14.sp,
                                  fontColor: AppColors.green)),
                        ),
                      ],
                    ),
                  Gap(12.h),
                  Text('Purchase Order Name',
                      style: TextStyles.semiBold(16.sp)),
                  Gap(12.h),
                  CommonTextField(
                    keyboardType: TextInputType.name,
                    controller: controller.purchaseRecordNumberController,
                    hintText: 'Enter Name',
                    inputFormatters: [appController.stringAndDigitTextFormat],
                  ),
                  Gap(12.h),
                  Text(
                    'Invoice Name (Optional)',
                    style: TextStyles.semiBold(16.sp),
                  ),
                  Gap(12.h),
                  CommonTextField(
                    hintText: 'Search/Select Invoice',
                    onChanged: (p0) {
                      controller.isInvoiceSelected = false;
                      controller.update();
                      if (controller.selectedInvoiceId != null) {
                        controller.selectedInvoiceId = null;
                        controller.invoiceNameController.clear();
                      }
                    },
                    controller: controller.invoiceNameController,
                    prefixIcon: SizedBox(
                      height: 18.sp,
                      width: 18.sp,
                      child: Center(
                        child: Assets.icons.person.svg(),
                      ),
                    ),
                  ),
                  if (controller.invoiceNameController.text.isNotEmpty &&
                      controller.isInvoiceSelected == false)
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
                            constraints: BoxConstraints(maxHeight: 350.h),
                            child: Scrollbar(
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: controller.filteredInvoices.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return InkWell(
                                    onTap: () {
                                      controller.selectedInvoiceId =
                                          controller.filteredInvoices[index].id;
                                      controller.invoiceNameController.text =
                                          controller.filteredInvoices[index]
                                                  .invoiceNumber ??
                                              '';
                                      controller.isInvoiceSelected = true;
                                      appController.closeKeyboard();
                                    },
                                    child: Container(
                                      margin: EdgeInsets.all(2.h),
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(10),
                                      decoration: const BoxDecoration(
                                          color: AppColors.white,
                                          boxShadow: [
                                            BoxShadow(
                                                color: AppColors.f9f9f9,
                                                spreadRadius: 2,
                                                blurRadius: 2)
                                          ]),
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: ListTile(
                                          minTileHeight: 40.h,
                                          minVerticalPadding: 0.0,
                                          contentPadding: EdgeInsets.zero,
                                          leading: CircleAvatar(
                                            child: Assets.icons.person
                                                .svg(height: 20.h, width: 20.w),
                                          ),
                                          title: Text(
                                              controller.filteredInvoices[index]
                                                      .client?.name ??
                                                  '',
                                              style:
                                                  TextStyles.semiBold(16.sp)),
                                          subtitle: Text(
                                              controller.filteredInvoices[index]
                                                  .invoiceNumber!,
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
                    ),
                  Gap(35.h),
                  CommonButton(
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Save',
                          style: TextStyles.semiBold(
                            18,
                            fontColor: AppColors.white,
                          ),
                        ),
                        const Gap(10),
                        Assets.icons.nextArrow.svg(),
                      ],
                    ),
                    onPressed: controller.onPressedEditPurchaseRecordNumber,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
