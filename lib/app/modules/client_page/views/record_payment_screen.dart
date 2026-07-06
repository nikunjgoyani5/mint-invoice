import '../../../../exports.dart';
import '../../../service/money_formatter.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../controllers/client_page_controller.dart';

class RecordPaymentScreen extends StatelessWidget {
  final String type;

  const RecordPaymentScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientPageController>(builder: (ctrl) {
      return WillPopScope(
        onWillPop: () async {
          ctrl.clearRecordPaymentScreenData();
          return true;
        },
        child: GestureDetector(
          onTap: () {
            appController.closeKeyboard();
          },
          child: Scaffold(
            appBar: AppBar(
              shape: const Border(
                  bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () {
                  ctrl.clearRecordPaymentScreenData();
                  Get.back();
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Record Payment',
                style: TextStyles.semiBold(
                  20.spMax,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              actions: const [
                // Padding(
                //   padding: EdgeInsets.only(right: 20.w, left: 5.w),
                //   child: Lottie.asset(
                //       AppAnimationJsonString.guidPlayButtonGreen,
                //       height: 50.h,
                //       width: 50.w),
                // )
              ],
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.all(20.sp),
              child: CommonButton(
                  onPressed: () {
                    if (ctrl.formKey.currentState!.validate()) {
                      ctrl.onSubmitPressed(type);
                    }
                  },
                  widget: Text(
                    'Submit',
                    style: TextStyles.bold(20.sp, fontColor: AppColors.white),
                  )),
            ),
            body: ListView(
              children: [
                Text(
                  'Payment Date',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  controller: ctrl.expenseDateController,
                  hintText: 'Select Date',
                  readOnly: true,
                  onTap: ctrl.pickExpenseDate,
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.blueShade2nd,
                  ),
                ),
                Gap(20.h),
                Text(
                  'Amount to be paid',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                Form(
                  key: ctrl.formKey,
                  child: CommonTextField(
                    hintText: 'Enter Amount',
                    controller: ctrl.amountToBePainController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      TwoDecimalInputFormatter(),
                    ],
                    validator: (val) => ctrl.validator(val, 'Amount'),
                    errorBorderSide: const BorderSide(color: AppColors.red),
                    focusedErrorBorderSide:
                        const BorderSide(color: AppColors.red),
                    onChanged: (val) {
                      if (val.isNotEmpty) {
                        if (double.parse(val) >
                            (ctrl.ledgerList?.totalAmount ?? 0)) {
                          ctrl.amountToBePainController.text = (ctrl
                                      .ledgerList?.totalAmount
                                      ?.toStringAsFixed(2) ??
                                  0)
                              .toString();
                        }
                      }
                    },
                  ),
                ),
                Gap(12.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pending: ',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Text(
                        '${appController.currencySymbolOnly}${moneyFormatter(ctrl.ledgerList?.totalAmount ?? 0.0)}',
                        // '${appController.currencySymbolOnly}${ctrl.ledgerList?.totalAmount?.toStringAsFixed(2) ?? 0.0}',
                        style: TextStyles.semiBold(16.sp,
                            fontColor: AppColors().dynamicThemeColor),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: type == 'Pay In',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Gap(20.h),
                      Text(
                        'Invoice',
                        style: TextStyles.semiBold(16.sp),
                      ),
                      Gap(12.h),
                      CommonDropDownWidget(
                        widget: Container(
                          constraints: const BoxConstraints(maxHeight: 240),
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 12.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(color: AppColors.d9d9d9)),
                          child: (ctrl.clientDetail?.data?.invoices != null &&
                                  (ctrl.clientDetail?.data?.invoices ?? [])
                                      .isNotEmpty)
                              ? Scrollbar(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children:
                                          (ctrl.clientDetail?.data?.invoices ??
                                                  [])
                                              .where((e) => [
                                                    'unpaid',
                                                    'overdue'
                                                  ].contains(e.invoiceStatus
                                                      ?.toLowerCase()))
                                              .map(
                                        (inv) {
                                          return GestureDetector(
                                            onTap: () {
                                              ctrl.selectedInvoiceId = inv.id;
                                              ctrl.selectedInvoiceName =
                                                  inv.invoiceNumber;
                                              ctrl.update();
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
                                                  contentPadding:
                                                      EdgeInsets.zero,
                                                  leading: CircleAvatar(
                                                    child: Assets
                                                        .icons.inventory
                                                        .svg(
                                                            height: 20,
                                                            width: 20),
                                                  ),
                                                  title: Text(
                                                    inv.invoiceNumber ?? '',
                                                    style: TextStyles.semiBold(
                                                        16.sp),
                                                  ),
                                                  trailing:
                                                      (ctrl.selectedInvoiceId ==
                                                              inv.id)
                                                          ? Assets.icons.checked
                                                              .svg()
                                                          : const SizedBox
                                                              .shrink(),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ).toList(),
                                    ),
                                  ),
                                )
                              : const Center(
                                  child: Text('No invoice found.'),
                                ),
                        ),
                        isOpenDropDown: false,
                        displayText:
                            ctrl.selectedInvoiceName ?? 'Select Invoice',
                        displayTextColor: (ctrl.selectedInvoiceName != null &&
                                ctrl.selectedInvoiceName!.isNotEmpty)
                            ? AppColors.black
                            : AppColors.grey929da9,
                      ),
                    ],
                  ),
                ),
                Gap(20.h),
                Text(
                  ' Payment type',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(5.h),
                Wrap(
                    spacing: 10,
                    runSpacing: 5,
                    children: ctrl.paymentOptions.map((paymentType) {
                      return ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            (ctrl.selectedPaymentType == paymentType)
                                ? Assets.icons.icCheckRound.svg()
                                : const SizedBox.shrink(),
                            Gap((ctrl.selectedPaymentType == paymentType)
                                ? 10.w
                                : 0.w),
                            Text(paymentType),
                          ],
                        ),
                        selected: ctrl.selectedPaymentType == paymentType,
                        selectedColor:
                            AppColors().dynamicThemeColor.withOpacity(0.1),
                        showCheckmark: false,
                        labelStyle: TextStyles.semiBold(
                          16.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              30), // Unselected chip shape
                          side: const BorderSide(
                            color: AppColors.transparent,
                          ),
                        ),
                        backgroundColor: AppColors.f9f9f9,
                        onSelected: (bool selected) {
                          ctrl.selectedPaymentType = paymentType;
                          ctrl.update();
                        },
                      );
                    }).toList()),
                Gap(20.h),
                Text(
                  'Add Note',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.h),
                CommonTextField(
                  hintText: 'Add Note',
                  controller: ctrl.recordNoteController,
                  textInputAction: TextInputAction.newline,
                ),
              ],
            ).paddingAll(15),
          ),
        ),
      );
    });
  }
}
