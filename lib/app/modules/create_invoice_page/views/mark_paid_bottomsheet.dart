part of 'create_invoice_page_view.dart';

class MarkPaidBottomSheet extends GetView<CreateInvoicePageController> {
  const MarkPaidBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => CommonBottomSheet(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(20.sp),
              ListView.builder(
                shrinkWrap: true,
                itemCount: controller.markPaymentMethodList.length,
                itemBuilder: (context, i) {
                  return Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.h),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: controller.markPaymentMethodList[i]['icon'],
                        ),
                        title: Text(
                          controller.markPaymentMethodList[i]['name'],
                          style: TextStyles.bold(16.sp),
                        ),
                        trailing: CustomCheckbox(
                            activeColor: AppColors().dynamicThemeColor,
                            size: 16,
                            value: controller.markPaymentMethodList[i]
                                ['isSelected'],
                            onChanged: (val) {
                              controller.markPaymentMethodList[i]
                                  ['isSelected'] = val;
                              controller.isSelectedMarkPaidOptions = controller
                                  .markPaymentMethodList
                                  .any((item) => item['isSelected']);
                              controller.update();
                            }),
                      ));
                },
              ),
              Gap(20.sp),
              CommonButton(
                onPressed: controller.isSelectedMarkPaidOptions
                    ? controller.onClickMarkPaidDone
                    : null,
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Done',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                    Gap(20.h),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
              ),
              Gap(20.sp),
            ],
          ),
        )));
  }
}
