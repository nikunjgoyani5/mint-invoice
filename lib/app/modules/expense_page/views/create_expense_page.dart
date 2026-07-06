import '../../../../exports.dart';
import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../data/models/expense_model.dart';
import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../../../theme/common_widget/common_switch_tile_view.dart';
import '../../../utils/firebase_events.dart';
import '../controllers/expense_page_controller.dart';

class CreateExpensePage extends StatefulWidget {
  final ExpenseData? expense;

  const CreateExpensePage({super.key, this.expense});

  @override
  State<CreateExpensePage> createState() => _CreateExpensePageState();
}

class _CreateExpensePageState extends State<CreateExpensePage> {
  FocusNode expenseNameFocusNode = FocusNode();

  setAllFeilds() {
    if (widget.expense != null) {
      ExpensePageController controller = Get.find();
      controller.setExpense(widget.expense!);
    }
  }

  @override
  void initState() {
    FirebaseEvents.setFirebaseEvent('create_expense_screen', {});
    expenseNameFocusNode.requestFocus();
    setAllFeilds();
    ExpensePageController controller = Get.find();
    controller.selectedTabBarTab = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ExpensePageController>(
      builder: (controller) => WillPopScope(
        onWillPop: () async {
          await adService.showInterAds(() async {
            await controller.onPressedExpenseBack();
          }, AdsLabel.expenseIntrestitial);
          return true;
        },
        child: GestureDetector(
          onTap: () => appController.closeKeyboard(),
          child: DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: AppBar(
                shape: const Border(
                    bottom:
                        BorderSide(color: AppColors.appbarBorder, width: 3)),
                scrolledUnderElevation: 0,
                leading: InkWell(
                  child: Center(child: Assets.icons.backArrow.svg()),
                  onTap: () async {
                    HapticFeedback.vibrate();
                    await adService.showInterAds(() async {
                      await controller.onPressedExpenseBack();
                    }, AdsLabel.expenseIntrestitial);
                    // Navigator.pop(context);
                  },
                ),
                title: Text(
                  'Expense',
                  style: TextStyles.semiBold(22.sp,
                      fontColor: AppColors.blueShade2nd),
                ),
                centerTitle: false,
                // actions: [
                //   Padding(
                //     padding: EdgeInsets.only(right: 20.w, left: 5.w),
                //     child: Lottie.asset(
                //         AppAnimationJsonString.guidPlayButtonGreen,
                //         height: 50.h,
                //         width: 50.w),
                //   )
                // ],
              ),
              body: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(15.h),
                    // Expense number
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Expense Name',
                            style: TextStyles.semiBold(16.sp),
                          ),
                          Gap(12.h),
                          CommonTextField(
                              controller: controller.expenseNumberControler,
                              hintText: 'Enter expense name',
                              focusNode: expenseNameFocusNode,
                              inputFormatters: [
                                appController.stringAndDigitTextFormat
                              ],
                              onChanged: (val) {
                                if (val.isNotEmpty) {
                                  controller.expenseNumber = val;
                                } else {
                                  controller.expenseNumber = '';
                                }
                              },
                              validator: (val) =>
                                  controller.validator(val, 'Expense Name'),
                              errorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              focusedErrorBorderSide:
                                  const BorderSide(color: AppColors.red),
                              keyboardType: TextInputType.name,
                              readOnly: false),
                          /*        GestureDetector(
                        onTap: controller.editExpenseNumber,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: 20.w, top: 5.h, bottom: 5.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.f9f9f9),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Obx(() => Text(
                                    'Expense #${controller.expenseNumber}',
                                    style: TextStyles.semiBold(
                                        16.sp,
                                        fontColor:
                                        AppColors().dynamicThemeColor),
                                  )),
                                  Gap(3.sp),
                                  Obx(() => Row(children: [
                                    Text(
                                      DateFormat('yMMMMd').format(
                                          controller
                                              .expenseDate ??
                                              DateTime.now()),
                                      style: TextStyles.semiBold(
                                          16.sp,
                                          fontColor:
                                          AppColors.grey929da9),
                                    ),
                                  ])),
                                ],
                              ),
                              TextButton(
                                onPressed: () {
                                  controller.editExpenseNumber();
                                },
                                child: Text(
                                  'Edit',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),*/
                        ],
                      ),
                    ),
                    Gap(30.h),
                    // Tabs
                    TabBar(
                        labelColor: AppColors().dynamicThemeColor,
                        indicatorColor: AppColors().dynamicThemeColor,
                        labelPadding: EdgeInsets.only(bottom: 11.sp, top: 5.sp),
                        onTap: (value) {
                          controller.selectedTabBarTab = value;
                          controller.update();
                        },
                        tabs: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              controller.selectedTabBarTab == 0
                                  ? Assets.icons.icPricingSelected.svg(
                                      colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))
                                  : Assets.icons.icPricing.svg(),
                              Gap(10.h),
                              const Text('Pricing'),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              controller.selectedTabBarTab == 1
                                  ? Assets.icons.icProductMoreSelected.svg(
                                      colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))
                                  : Assets.icons.icProductMore.svg(),
                              Gap(10.h),
                              const Text('Other'),
                            ],
                          ),
                        ]),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: TabBarView(
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              // Pricing tab
                              ListView(
                                controller: controller.scrollController,
                                children: [
                                  Gap(30.h),
                                  // Currency
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // SizedBox(
                                      //   width: 140.w,
                                      //   child: Column(
                                      //     crossAxisAlignment:
                                      //         CrossAxisAlignment.start,
                                      //     children: [
                                      //       Text(
                                      //         'Currency',
                                      //         style: TextStyles.semiBold(16.sp),
                                      //       ),
                                      //       Gap(12.h),
                                      //       CommonTextField(
                                      //         hintText:
                                      //             appController.currencySymbol,
                                      //         readOnly: true,
                                      //         controller:
                                      //             controller.currencyController,
                                      //         onTap: () {
                                      //           showCurrencyPicker(
                                      //             context: context,
                                      //             showFlag: true,
                                      //             showCurrencyName: true,
                                      //             showCurrencyCode: true,
                                      //             onSelect: (Currency currency) {
                                      //               controller.currencyController
                                      //                       .text =
                                      //                   '${currency.symbol}  ${currency.code}';
                                      //               controller.update();
                                      //               // controller.currency = currency;
                                      //             },
                                      //           );
                                      //         },
                                      //         suffixIcon: Assets.icons.downMenu.svg(
                                      //           height: 10.h,
                                      //           width: 10.w,
                                      //           fit: BoxFit.scaleDown,
                                      //           color: AppColors.black,
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      // Gap(8.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Amount',
                                              style: TextStyles.semiBold(16.sp),
                                            ),
                                            Gap(12.h),
                                            CommonTextField(
                                              // height: 60.h,
                                              keyboardType: const TextInputType
                                                  .numberWithOptions(
                                                signed: true,
                                                decimal: true,
                                              ),
                                              inputFormatters: [
                                                TwoDecimalInputFormatter(),
                                              ],
                                              hintText: 'Amount',
                                              controller:
                                                  controller.amountController,
                                              onChanged: (p0) {
                                                setState(() {});
                                              },

                                              validator: (val) => controller
                                                  .validator(val, 'Amount'),
                                              errorBorderSide: const BorderSide(
                                                  color: AppColors.red),
                                              focusedErrorBorderSide:
                                                  const BorderSide(
                                                      color: AppColors.red),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                  Gap(20.h),
                                  // Vendor name
                                  Text(
                                    'Vendor Name',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  CommonTextField(
                                    hintText: 'vendor name',
                                    controller: controller.vendorNameController,
                                    onChanged: (p0) {
                                      setState(() {});
                                    },
                                    validator: (val) => controller.validator(
                                        val, 'Vendor name'),
                                    errorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    focusedErrorBorderSide:
                                        const BorderSide(color: AppColors.red),
                                    inputFormatters: [
                                      appController.stringAndDigitTextFormat
                                    ],
                                  ),
                                  Gap(20.sp),
                                  // Categories
                                  Text(
                                    'Categories',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  CommonDropDownWidget(
                                    widget: Container(
                                      constraints:
                                          const BoxConstraints(maxHeight: 240),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w, vertical: 0.h),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                          border: Border.all(
                                              color: AppColors.d9d9d9)),
                                      child: Scrollbar(
                                        child: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children:
                                                controller.categoryList.map(
                                              (category) {
                                                return GestureDetector(
                                                  onTap: () {
                                                    controller
                                                        .onDropSelect(category);
                                                  },
                                                  child: Container(
                                                    width: double.infinity,
                                                    decoration:
                                                        const BoxDecoration(
                                                            color: Colors
                                                                .transparent),
                                                    margin: EdgeInsets.only(
                                                        bottom: 8.h),
                                                    child: Row(
                                                      children: [
                                                        controller.selectedValue ==
                                                                category
                                                            ? Icon(
                                                                Icons.check_box,
                                                                size: 26.h,
                                                                color: AppColors()
                                                                    .dynamicThemeColor,
                                                              )
                                                            : Icon(
                                                                Icons
                                                                    .check_box_outline_blank,
                                                                size: 26.h,
                                                                color: Colors
                                                                    .black),
                                                        Gap(10.w),
                                                        Text(category,
                                                            style: TextStyles.medium(
                                                                17.sp,
                                                                fontColor: controller
                                                                            .selectedValue ==
                                                                        category
                                                                    ? AppColors()
                                                                        .dynamicThemeColor
                                                                    : AppColors
                                                                        .black)),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ).toList(),
                                          ),
                                        ),
                                      ),
                                    ),
                                    isOpenDropDown: controller.isDropDown,
                                    displayText: controller.selectedValue,
                                    displayTextColor: AppColors.black,
                                  ),
                                  Gap(20.h),
                                  Text(
                                    'Date',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  CommonTextField(
                                    controller:
                                        controller.expenseDateController,
                                    hintText: 'Select Date',
                                    readOnly: true,
                                    onTap: controller.pickExpenseDate,
                                    suffixIcon: const Icon(
                                      Icons.calendar_today,
                                      color: AppColors.grey929da9,
                                    ),
                                  ),
                                  Gap(20.h),
                                  Text(
                                    'Payment Status',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  commonSwitchTileView(
                                    controller.isPaid ? 'Paid' : 'Unpaid',
                                    controller.isPaid,
                                    (p0) {
                                      controller.toggleSwitch();
                                    },
                                  ),
                                  Gap(20.h),
                                  Text(
                                    'Tax',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  CommonTextField(
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                      signed: true,
                                      decimal: true,
                                    ),
                                    inputFormatters: [
                                      TwoDecimalInputFormatter(),
                                    ],
                                    hintText: 'Tax in Percentage',
                                    controller: controller.taxController,
                                    onChanged: (p0) {
                                      setState(() {
                                        if (controller
                                            .taxController.text.isNotEmpty) {
                                          double? tax = double.parse(
                                              controller.taxController.text);
                                          if (tax > 100) {
                                            controller.taxController.text =
                                                '100';
                                          }
                                        }
                                      });
                                    },
                                  ),
                                  Gap(25.h),
                                ],
                              ),
                              // Other
                              ListView(
                                controller: controller.scrollController,
                                children: [
                                  Gap(20.h),
                                  Text(
                                    'Add Photo',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  GetBuilder<ExpensePageController>(
                                    builder: (controller) {
                                      return GestureDetector(
                                        onTap: () async {
                                          // Ensure the photo is picked and the state is updated correctly
                                          String? pickedFile = await FileService
                                              .pickFileBottomsheet();
                                          if (pickedFile != null) {
                                            controller.photoEditingController
                                                .text = pickedFile;
                                            controller
                                                .update(); // Update the controller after the text change
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15.sp),
                                          height: 60.h,
                                          width: Get.width,
                                          alignment: Alignment.centerLeft,
                                          decoration: BoxDecoration(
                                            color: AppColors.white,
                                            border: Border.all(
                                              width: 1,
                                              color: const Color(0xffD8DDE3),
                                            ),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10.r)),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Assets.icons.attachPhoto.svg(
                                                height: 18.w,
                                                width: 18.w,
                                                colorFilter: ColorFilter.mode(
                                                  AppColors().dynamicThemeColor,
                                                  BlendMode.srcIn,
                                                ),
                                              ),
                                              Gap(20.w),
                                              Expanded(
                                                child: Text(
                                                  (controller
                                                          .photoEditingController
                                                          .text
                                                          .isEmpty)
                                                      ? 'Attach photo'
                                                      : controller
                                                          .photoEditingController
                                                          .text,
                                                  style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: (controller
                                                            .photoEditingController
                                                            .text
                                                            .isEmpty)
                                                        ? AppColors.grey929da9
                                                        : AppColors.black,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              (controller.photoEditingController
                                                      .text.isNotEmpty)
                                                  ? IconButton(
                                                      onPressed: () {
                                                        controller
                                                            .photoEditingController
                                                            .clear();
                                                        controller
                                                            .update(); // Clear the controller's text and update
                                                      },
                                                      iconSize: 22.sp,
                                                      icon: const Icon(
                                                        Icons.cancel,
                                                        color: AppColors.red,
                                                      ),
                                                    )
                                                  : const SizedBox.shrink(),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  Gap(20.h),
                                  Text(
                                    'Description',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(12.h),
                                  CommonTextField(
                                    hintText: 'Description',
                                    controller:
                                        controller.descriptionController,
                                    maxLines: 4,
                                    textInputAction: TextInputAction.newline,
                                    keyboardType: TextInputType.multiline,
                                    onChanged: (p0) {
                                      setState(() {});
                                    },
                                  ),
                                  Gap(25.h),
                                ],
                              )
                            ]),
                      ),
                    )
                  ],
                ),
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                child: CommonButton(
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.expense != null ? 'Update' : 'Create',
                          style: TextStyles.semiBold(20.sp,
                              fontColor: AppColors.white)),
                      Gap(20.w),
                      Assets.icons.nextArrow.svg(),
                    ],
                  ),
                  onPressed: () async {
                    if (controller.formKey.currentState!.validate()) {
                      if (widget.expense != null) {
                        await adService.showInterAds(() async {
                          await controller.onPressedUpdateExpense(
                              pl, widget.expense!.id!);
                        }, AdsLabel.expenseIntrestitial);
                      } else {
                        await adService.showInterAds(() async {
                          await controller.onPressedCreateExpanse(pl);
                        }, AdsLabel.expenseIntrestitial);
                      }
                    }
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
