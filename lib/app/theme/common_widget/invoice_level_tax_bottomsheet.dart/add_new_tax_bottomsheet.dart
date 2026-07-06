import '../../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';

import '../../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';

import '../../../data/repositories/tax_repository.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../common_snack_bar.dart';

import 'tax_listing_bottomsheet.dart';

import '../custom_check_box/custom_checkbox.dart';

import '../../../../exports.dart';

class AddNewTaxBottomsheet extends StatefulWidget {
  final String page;
  const AddNewTaxBottomsheet({super.key, required this.page});

  @override
  State<AddNewTaxBottomsheet> createState() => _AddNewTaxBottomsheetState();
}

class _AddNewTaxBottomsheetState extends State<AddNewTaxBottomsheet> {
  TextEditingController newTaxLabelController = TextEditingController();
  TextEditingController newTaxRateController = TextEditingController();
  FocusNode addTaxLblFocusNode = FocusNode();
  bool isTaxDeduction = false;
  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;

  initializeController() {
    if (widget.page == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      createEstimatePageController = Get.find<CreateEstimatePageController>();
    }
  }

  @override
  void initState() {
    addTaxLblFocusNode.requestFocus();
    initializeController();
    super.initState();
  }

  createNewTax(ProgressLoader pl) async {
    if (newTaxLabelController.text.isEmpty) {
      showSnackBar(
        title: 'Tax',
        message: 'Tax label is required',
        bgColor: AppColors.red,
      );
    } else if (newTaxRateController.text.isEmpty) {
      showSnackBar(
        title: 'Tax',
        message: 'Tax rate is required',
        bgColor: AppColors.red,
      );
    } else {
      appController.closeKeyboard();
      await pl.show();
      try {
        final res = await TaxRepository.createInvLvlTax(
          data: {
            'label': newTaxLabelController.text,
            'businessId': StorageService.getBusinessId(),
            'value': newTaxRateController.text,
            'taxDeduction': isTaxDeduction ? 1 : 0
          },
        );
        if (widget.page == 'Invoice') {
          await createInvoicePageController.getAllInvLvlTax();
          createInvoicePageController.update();
        } else if (widget.page == 'Estimate') {
          await createEstimatePageController.getAllInvLvlTax();
          createEstimatePageController.update();
        }
        await pl.hide();
        newTaxLabelController.clear();
        newTaxRateController.clear();
        isTaxDeduction = false;
        Get.back();
        if (Get.isBottomSheetOpen == false) {
          Get.bottomSheet(
            TaxListingBottomsheet(
              page: widget.page,
            ),
            isScrollControlled: true,
          );
        }

        showSnackBar(
            title: 'Tax',
            message: res?.data['message'] ?? 'Tax create successfully!');
      } catch (e) {
        log('Add New Tax Error :- $e');
        await pl.hide();
      }
    }
  }

  updateTax(ProgressLoader pl) async {
    if (newTaxLabelController.text.isEmpty) {
      showSnackBar(
        title: 'Tax',
        message: 'Tax label is required',
        bgColor: AppColors.red,
      );
    } else if (newTaxRateController.text.isEmpty) {
      showSnackBar(
        title: 'Tax',
        message: 'Tax rate is required',
        bgColor: AppColors.red,
      );
    } else {
      await pl.show();
      try {
        final res = await TaxRepository.updateInvLvlTax(
          taxId: '',
          data: {
            'label': newTaxLabelController.text,
            'businessId': StorageService.getBusinessId(),
            'value': newTaxRateController.text,
            'taxDeduction': isTaxDeduction ? 1 : 0
          },
        );
        await pl.hide();
        newTaxLabelController.clear();
        newTaxRateController.clear();
        isTaxDeduction = false;
        showSnackBar(
            title: 'Tax',
            message: res?.data['message'] ?? 'Tax Update successfully!');
      } catch (e) {
        log('Update Tax Error :- $e');
        await pl.hide();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: SingleChildScrollView(
        child: CommonBottomSheet(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add New Tax',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(20.h),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Label',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(10.sp),
                          CommonTextField(
                            maxLines: 1,
                            controller: newTaxLabelController,
                            keyboardType: TextInputType.streetAddress,
                            focusNode: addTaxLblFocusNode,
                            hintText: 'Enter Label (GST/TDS)',
                            validator: (p0) {
                              if (p0 == null || p0.isEmpty) {
                                return S.of(context).pleaseEnterACity;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    Gap(12.sp),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Tax in Percentage',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(10.sp),
                          CommonTextField(
                            maxLines: 1,
                            controller: newTaxRateController,
                            keyboardType: const TextInputType.numberWithOptions(
                              signed: true,
                              decimal: true,
                            ),
                            inputFormatters: [
                              TwoDecimalInputFormatter(),
                            ],
                            hintText: 'Enter Tax in Percentage',
                            onChanged: (val) {
                              if (val.isNotEmpty) {
                                double percentage =
                                    double.parse(val.toString());
                                if (percentage > 100) {
                                  newTaxRateController.text = '100';
                                }
                              }
                            },
                            validator: (p0) {
                              if (p0 == null || p0.isEmpty) {
                                return S.of(context).pleaseEnterAPostalCode;
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(20.h),
                Row(
                  children: [
                    CustomCheckbox(
                      activeColor: AppColors.green,
                      size: 18.sp,
                      value: isTaxDeduction,
                      onChanged: (value) {
                        setState(() {
                          isTaxDeduction = value;
                        });
                      },
                    ),
                    Gap(10.w),
                    Text(
                      'Add this Tax as a Deduction',
                      style: TextStyles.medium(16.sp),
                    )
                  ],
                ),
                Gap(100.h),
                CommonButton(
                  onPressed: () async {
                    createNewTax(pl);
                  },
                  widget: Text(
                    'Save',
                    style: TextStyles.bold(
                      18.sp,
                      fontColor: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
