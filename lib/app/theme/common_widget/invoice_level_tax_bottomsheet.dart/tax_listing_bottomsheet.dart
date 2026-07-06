import 'package:flutter/cupertino.dart';

import '../../../data/repositories/tax_repository.dart';
import '../../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../custom_check_box/custom_checkbox.dart';

import '../common_delete_warning_bottomsheet.dart';

import '../../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';
import 'add_new_tax_bottomsheet.dart';

import '../../../../exports.dart';

class TaxListingBottomsheet extends StatefulWidget {
  final String page;
  const TaxListingBottomsheet({super.key, required this.page});

  @override
  State<TaxListingBottomsheet> createState() => _TaxListingBottomsheetState();
}

class _TaxListingBottomsheetState extends State<TaxListingBottomsheet> {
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
    initializeController();
    super.initState();
  }

  deleteTax(ProgressLoader pl, String taxID) async {
    try {
      if (widget.page == 'Invoice') {
        await pl.show();
        await TaxRepository.deleteInvLvlTax(taxID: taxID);
        for (var element in createInvoicePageController.selectedInvLvlTax) {
          if (element.id == taxID) {
            createInvoicePageController.selectedInvLvlTax.remove(element);
            break;
          }
        }
        await createInvoicePageController.getAllInvLvlTax();
        await pl.hide();
        Get.back();
      } else if (widget.page == 'Estimate') {
        await pl.show();
        await TaxRepository.deleteInvLvlTax(taxID: taxID);
        for (var element in createEstimatePageController.selectedInvLvlTax) {
          if (element.id == taxID) {
            createEstimatePageController.selectedInvLvlTax.remove(element);
            break;
          }
        }
        await createEstimatePageController.getAllInvLvlTax();
        await pl.hide();
        Get.back();
      }
      await pl.hide();
      setState(() {});
    } catch (e) {
      await pl.hide();
    }
  }

  bool isTaxSelected(String page) {
    if (page == 'Invoice') {
      return createInvoicePageController.taxList
              .any((e) => e.isSelected == true) ||
          createInvoicePageController.countryBaseTaxList
              .any((e) => e.isSelected == true);
    } else if (page == 'Estimate') {
      return createEstimatePageController.taxList
              .any((e) => e.isSelected == true) ||
          createEstimatePageController.countryBaseTaxList
              .any((e) => e.isSelected == true);
    }
    return false;
  }

  void saveTax(String page) {
    if (page == 'Invoice') {
      createInvoicePageController.onSaveSelectedTax();
    } else if (page == 'Estimate') {
      createEstimatePageController.onSaveSelectedTax();
    }
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Column(
          // shrinkWrap: true,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonBottomSheet(
              height: MediaQuery.of(context).size.height - 250.h,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tax List & Add New Tax',
                      style: TextStyles.semiBold(25.sp,
                          fontColor: AppColors.black),
                    ).paddingOnly(left: 15),
                    CupertinoButton(
                      onPressed: () async {
                        // Get.back();
                        Get.back();
                        await Get.bottomSheet(
                            AddNewTaxBottomsheet(
                              page: widget.page,
                            ),
                            isScrollControlled: true);
                        // setState(() {});
                      },
                      child: Row(
                        children: [
                          const Icon(
                            Icons.add,
                            color: AppColors.green,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            'Add new Tax',
                            style: TextStyles.medium(
                              20.sp,
                              fontColor: AppColors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(5.h),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          (widget.page == 'Invoice' &&
                                  createInvoicePageController.taxList.isEmpty)
                              ? Column(
                                  children: [
                                    Gap(200.h),
                                    Center(
                                      child: Text(
                                        'No Tax Found',
                                        style: TextStyles.semiBold(14),
                                      ),
                                    ),
                                  ],
                                )
                              : (widget.page == 'Estimate' &&
                                      createEstimatePageController
                                          .taxList.isEmpty)
                                  ? Column(
                                      children: [
                                        Gap(200.h),
                                        Center(
                                          child: Text(
                                            'No Tax Found',
                                            style: TextStyles.semiBold(14),
                                          ),
                                        ),
                                      ],
                                    )
                                  : ListView.separated(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      separatorBuilder: (context, index) =>
                                          Gap(5.sp),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      itemCount: (widget.page == 'Invoice')
                                          ? createInvoicePageController
                                              .taxList.length
                                          : createEstimatePageController
                                              .taxList.length,
                                      itemBuilder: (context, index) {
                                        return Obx(() => GestureDetector(
                                              onTap: () {
                                                if (widget.page == 'Invoice') {
                                                  if (createInvoicePageController
                                                          .taxList[index]
                                                          .isSelected ==
                                                      true) {
                                                    createInvoicePageController
                                                        .taxList[index]
                                                        .isSelected = false;
                                                  } else {
                                                    createInvoicePageController
                                                        .taxList[index]
                                                        .isSelected = true;
                                                  }
                                                  createInvoicePageController
                                                      .update();
                                                } else if (widget.page ==
                                                    'Estimate') {
                                                  if (createEstimatePageController
                                                          .taxList[index]
                                                          .isSelected ==
                                                      true) {
                                                    createEstimatePageController
                                                        .taxList[index]
                                                        .isSelected = false;
                                                  } else {
                                                    createEstimatePageController
                                                        .taxList[index]
                                                        .isSelected = true;
                                                  }
                                                  createEstimatePageController
                                                      .update();
                                                }
                                                setState(() {});
                                              },
                                              onLongPress: () {
                                                Get.bottomSheet(
                                                  CommonDeleteWarningBottomSheet(
                                                    onClose: () {
                                                      Get.back();
                                                    },
                                                    onCancel: () {
                                                      Get.back();
                                                    },
                                                    onDelete: () async {
                                                      if (widget.page ==
                                                          'Invoice') {
                                                        await deleteTax(
                                                            pl,
                                                            createInvoicePageController
                                                                    .taxList[
                                                                        index]
                                                                    .id ??
                                                                '');
                                                      } else if (widget.page ==
                                                          'Estimate') {
                                                        await deleteTax(
                                                            pl,
                                                            createEstimatePageController
                                                                    .taxList[
                                                                        index]
                                                                    .id ??
                                                                '');
                                                      }
                                                    },
                                                  ),
                                                  isScrollControlled: true,
                                                );
                                              },
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: 16.w,
                                                        right: 10.w),
                                                    decoration: BoxDecoration(
                                                      color: AppColors.webBg,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    height: 68.h,
                                                    child: Row(
                                                      children: [
                                                        CustomCheckbox(
                                                          value: (widget.page ==
                                                                  'Invoice')
                                                              ? createInvoicePageController
                                                                      .taxList[
                                                                          index]
                                                                      .isSelected ??
                                                                  false
                                                              : createEstimatePageController
                                                                      .taxList[
                                                                          index]
                                                                      .isSelected ??
                                                                  false,
                                                          size: 18.sp,
                                                          activeColor:
                                                              AppColors.green,
                                                          onChanged: (newVal) {
                                                            if (widget.page ==
                                                                'Invoice') {
                                                              createInvoicePageController
                                                                      .taxList[
                                                                          index]
                                                                      .isSelected =
                                                                  newVal;
                                                              createInvoicePageController
                                                                  .update();
                                                            } else if (widget
                                                                    .page ==
                                                                'Estimate') {
                                                              createEstimatePageController
                                                                      .taxList[
                                                                          index]
                                                                      .isSelected =
                                                                  newVal;
                                                              createEstimatePageController
                                                                  .update();
                                                            }
                                                            setState(() {});
                                                          },
                                                        ),
                                                        Gap(30.w),
                                                        Expanded(
                                                          child: Text(
                                                            (widget.page ==
                                                                    'Invoice')
                                                                ? createInvoicePageController
                                                                        .taxList[
                                                                            index]
                                                                        .label ??
                                                                    ''
                                                                : createEstimatePageController
                                                                        .taxList[
                                                                            index]
                                                                        .label ??
                                                                    '',
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style:
                                                                TextStyles.bold(
                                                              14,
                                                              fontColor:
                                                                  AppColors
                                                                      .black,
                                                            ),
                                                          ),
                                                        ),
                                                        Gap(30.w),
                                                        Text(
                                                          (widget.page ==
                                                                  'Invoice')
                                                              ? '${createInvoicePageController.taxList[index].taxDeduction == 1 ? '-' : ''} ${createInvoicePageController.taxList[index].value} %'
                                                              : '${createEstimatePageController.taxList[index].taxDeduction == 1 ? '-' : ''} ${createEstimatePageController.taxList[index].value} %',
                                                          style:
                                                              TextStyles.bold(
                                                            14,
                                                            fontColor: AppColors
                                                                .grey929da9,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  (widget.page == 'Invoice' &&
                                                          createInvoicePageController
                                                                  .taxList[
                                                                      index]
                                                                  .taxDeduction ==
                                                              1)
                                                      ? Align(
                                                          alignment:
                                                              const Alignment(
                                                                  1, -1),
                                                          child: Container(
                                                            height: 20.h,
                                                            width: 110.w,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: AppColors
                                                                  .redFFD7D7,
                                                              border:
                                                                  const Border(
                                                                top: BorderSide(
                                                                  color: AppColors
                                                                      .redFFD7D7,
                                                                ),
                                                                right:
                                                                    BorderSide(
                                                                  color: AppColors
                                                                      .redFFD7D7,
                                                                ),
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        8.r),
                                                                topRight: Radius
                                                                    .circular(
                                                                        14.r),
                                                              ),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                'Tax Deduction',
                                                                style: TextStyles
                                                                    .semiBold(
                                                                  12.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .red812121,
                                                                ),
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                                      : (widget.page ==
                                                                  'Estimate' &&
                                                              createEstimatePageController
                                                                      .taxList[
                                                                          index]
                                                                      .taxDeduction ==
                                                                  1)
                                                          ? Align(
                                                              alignment:
                                                                  const Alignment(
                                                                      1, -1),
                                                              child: Container(
                                                                height: 20.h,
                                                                width: 110.w,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: AppColors
                                                                      .redFFD7D7,
                                                                  border:
                                                                      const Border(
                                                                    top:
                                                                        BorderSide(
                                                                      color: AppColors
                                                                          .redFFD7D7,
                                                                    ),
                                                                    right:
                                                                        BorderSide(
                                                                      color: AppColors
                                                                          .redFFD7D7,
                                                                    ),
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .only(
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                            8.r),
                                                                    topRight: Radius
                                                                        .circular(
                                                                            14.r),
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child: Text(
                                                                    'Tax Deduction',
                                                                    style: TextStyles
                                                                        .semiBold(
                                                                      12.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .red812121,
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : const SizedBox
                                                              .shrink(),
                                                ],
                                              ),
                                            ));
                                      },
                                    ),
                          // Gap(5.h),
                          // ListView.separated(
                          //   shrinkWrap: true,
                          //   physics: const NeverScrollableScrollPhysics(),
                          //   itemCount: (widget.page == 'Invoice')
                          //       ? createInvoicePageController
                          //           .countryBaseTaxList.length
                          //       : createEstimatePageController
                          //           .countryBaseTaxList.length,
                          //   separatorBuilder: (context, index) => Gap(5.sp),
                          //   // padding: EdgeInsets.only(
                          //   //     top: 5.h,
                          //   //     left: 15.w,
                          //   //     right: 15.w,
                          //   //     bottom: 0.h),
                          //   itemBuilder: (context, index) {
                          //     return GestureDetector(
                          //       onTap: () {
                          //         if (widget.page == 'Invoice') {
                          //           if (createInvoicePageController
                          //                   .countryBaseTaxList[index]
                          //                   .isSelected ==
                          //               true) {
                          //             createInvoicePageController
                          //                 .countryBaseTaxList[index]
                          //                 .isSelected = false;
                          //           } else {
                          //             createInvoicePageController
                          //                 .countryBaseTaxList[index]
                          //                 .isSelected = true;
                          //           }
                          //           createInvoicePageController.update();
                          //         } else if (widget.page == 'Estimate') {
                          //           if (createEstimatePageController
                          //                   .countryBaseTaxList[index]
                          //                   .isSelected ==
                          //               true) {
                          //             createEstimatePageController
                          //                 .countryBaseTaxList[index]
                          //                 .isSelected = false;
                          //           } else {
                          //             createEstimatePageController
                          //                 .countryBaseTaxList[index]
                          //                 .isSelected = true;
                          //           }
                          //           createEstimatePageController.update();
                          //         }
                          //         setState(() {});
                          //       },
                          //       child: Container(
                          //         padding: EdgeInsets.only(
                          //             left: 16.w, right: 10.w),
                          //         decoration: BoxDecoration(
                          //           color: AppColors.webBg,
                          //           borderRadius: BorderRadius.circular(10.r),
                          //         ),
                          //         height: 68.h,
                          //         child: Row(
                          //           children: [
                          //             CustomCheckbox(
                          //               value: (widget.page == 'Invoice')
                          //                   ? createInvoicePageController
                          //                           .countryBaseTaxList[index]
                          //                           .isSelected ??
                          //                       false
                          //                   : createEstimatePageController
                          //                           .countryBaseTaxList[index]
                          //                           .isSelected ??
                          //                       false,
                          //               size: 18.sp,
                          //               activeColor: AppColors.green,
                          //               onChanged: (newVal) {
                          //                 if (widget.page == 'Invoice') {
                          //                   createInvoicePageController
                          //                       .countryBaseTaxList[index]
                          //                       .isSelected = newVal;
                          //                   createInvoicePageController
                          //                       .update();
                          //                 } else if (widget.page ==
                          //                     'Estimate') {
                          //                   createEstimatePageController
                          //                       .countryBaseTaxList[index]
                          //                       .isSelected = newVal;
                          //                   createEstimatePageController
                          //                       .update();
                          //                 }
                          //                 setState(() {});
                          //               },
                          //             ),
                          //             Gap(30.w),
                          //             Text(
                          //               (widget.page == 'Invoice')
                          //                   ? '${createInvoicePageController.countryBaseTaxList[index].label}'
                          //                   : '${createEstimatePageController.countryBaseTaxList[index].label}',
                          //               style: TextStyles.bold(
                          //                 14,
                          //                 fontColor: AppColors.black,
                          //               ),
                          //             ),
                          //             const Spacer(),
                          //             Text(
                          //               (widget.page == 'Invoice')
                          //                   ? '${createInvoicePageController.countryBaseTaxList[index].value} %'
                          //                   : '${createEstimatePageController.countryBaseTaxList[index].value} %',
                          //               style: TextStyles.bold(
                          //                 14,
                          //                 fontColor: AppColors.grey929da9,
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          //       ),
                          //     );
                          //   },
                          // ),
                          Gap(100.h),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: (widget.page == 'Invoice' &&
                      createInvoicePageController.taxList.isNotEmpty) ||
                  (widget.page == 'Estimate' &&
                      createEstimatePageController.taxList.isNotEmpty)
              ? Container(
                  color: Colors.white,
                  padding: EdgeInsets.all(20.sp),
                  child: CommonButton(
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Continue',
                          style: TextStyles.semiBold(18,
                              fontColor: AppColors.white),
                        ),
                        const Gap(10),
                        Assets.icons.nextArrow.svg(),
                      ],
                    ),
                    onPressed: () {
                      if (isTaxSelected(widget.page)) {
                        saveTax(widget.page);
                      } else {
                        appController
                            .showToast('Please select at least one tax');
                      }
                    },
                  ),
                )
              : const SizedBox.shrink(),
        )
      ],
    );
  }
}
