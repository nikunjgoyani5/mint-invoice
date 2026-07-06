import '../../../service/two_decimal_input_formatter.dart';
import '../../../theme/common_widget/common_rating_dialog.dart';
import '../../../theme/common_widget/signature_list_bottomsheet.dart';
import '../../../../exports.dart';
import '../../../data/models/all_tax_model.dart';
import '../../../data/models/team_member_model.dart';
import '../../../data/repositories/payment_details_repository.dart';
import '../../../data/repositories/setting_module_repository/team_member_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_expantiontile.dart';
import '../../../theme/common_widget/common_switch_tile_view.dart';
import '../../../theme/common_widget/common_textbutton.dart';
import '../../../utils/firebase_events.dart';
import '../../business_details_page/views/business_details_page_view.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../privacy_policy_page/privacy_policy_page.dart';
import '../../template_setting_screen/views/template_setting_screen_view.dart';
import '../../terms_of_use_page/terms_of_use_page.dart';
import '../controllers/settings_page_controller.dart';
import 'delete_business_screen/delete_business_screen.dart';
import 'feedback/feedback_screen.dart';
import 'get_support/get_support_screen.dart';

part 'business_details/business_address_bottomsheet.dart';

part 'business_details/business_contact_detailsheet.dart';

part 'business_details/business_gst_bottomsheet.dart';

part 'business_details/business_identification_bottomsheet.dart';

part 'edit_profile_bottomsheet.dart';

part 'language/language_view.dart';

part 'my_team/create_new_team.dart';

part 'my_team/my_team_page.dart';

part 'payment_options/bank_info_bottomsheet.dart';

part 'payment_options/cheque_bottomsheet.dart';

part 'payment_options/edit_delete_action_bottomshet.dart';

part 'payment_options/other_payment_bottomsheet.dart';

part 'payment_options/payment_details_page.dart';

part 'payment_options/payment_method_sheet.dart';

part 'payment_options/paypal_bottomsheet.dart';

part 'security/auto_lock_view.dart';

part 'security/change_password_view.dart';
part 'security/two_step_verification.dart';

part 'switch_account_bottomsheet.dart';

part 'tax_settings/tax_details_page.dart';

part 'templates_design_and_setting/curency_and_language_view.dart';

part 'templates_design_and_setting/custom_lable_view.dart';

part 'templates_design_and_setting/predefined_invoice_setting_view.dart';

part 'templates_design_and_setting/templete_adjustment_view.dart';

part 'templates_design_and_setting/texts_view.dart';

part 'templates_design_and_setting/theme_and_color_view.dart';

class SettingsPageView extends GetView<SettingsPageController> {
  const SettingsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Settings',
              style: TextStyles.semiBold(20.spMax,
                  fontColor: AppColors.blueShade2nd),
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                height: 100,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: GestureDetector(
                            onTap: controller.openEditProfileSheet,
                            child: CircleAvatar(
                              radius: 30.w,
                              backgroundColor: AppColors.white,
                              child: (appController.selectedBusiness == null)
                                  ? Stack(
                                      children: [
                                        Assets.images.logoSetting.svg(
                                            colorFilter: ColorFilter.mode(
                                          AppColors().dynamicThemeColor,
                                          BlendMode.srcIn,
                                        )),
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'LO\nGO',
                                            textAlign: TextAlign.center,
                                            style: TextStyles.semiBold(14.sp,
                                                fontColor: AppColors.white),
                                          ),
                                        )
                                      ],
                                    )
                                  : appController.selectedBusiness!.logo == null
                                      ? Stack(
                                          children: [
                                            Assets.images.logoSetting.svg(
                                                colorFilter: ColorFilter.mode(
                                              AppColors().dynamicThemeColor,
                                              BlendMode.srcIn,
                                            )),
                                            Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                'LO\nGO',
                                                textAlign: TextAlign.center,
                                                style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor: AppColors.white),
                                              ),
                                            )
                                          ],
                                        )
                                      : Container(
                                          height: 90.h,
                                          width: 90.w,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: AppColors()
                                                    .dynamicThemeColor,
                                                width: 1),
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                appController.selectedBusiness
                                                        ?.logo ??
                                                    '',
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          right: 12.5,
                          child: Container(
                            height: 25.h,
                            width: 25.h,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors().dynamicThemeColor,
                                border: Border.all(
                                    color: AppColors.white, width: 3)),
                            child: Assets.icons.editPenWhite
                                .svg(height: 5.h, width: 5.w),
                          ),
                        )
                      ],
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appController.selectedBusiness == null
                                ? 'Business Name'
                                : '${appController.selectedBusiness!.name}',
                            style: TextStyles.bold(18.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          InkWell(
                            onTap: controller.openSwitchAccountSheet,
                            child: Row(
                              children: [
                                Text(
                                  'Switch Account',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors().dynamicThemeColor,
                                      decoration: TextDecoration.underline),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColors().dynamicThemeColor,
                                  size: 22.sp,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    //  Spacer(),
                    // CustomSwitch(
                    //   value: false,
                    //   onChanged: (value) {},
                    //   icon1: Assets.icons.tileMenu,
                    //   icon2: Assets.icons.cardMenu,
                    // ),
                    const Gap(20)
                  ],
                ),
              ),
              (StorageService.getSubStatus() == false)
                  ? Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: GestureDetector(
                        onTap: () async {
                          FirebaseEvents.setFirebaseEvent(
                              'settings_IAP_screen_navigation_event', {});
                          if (appController.iapScreenIndex == 0) {
                            Get.toNamed(
                              Routes.SUBSCRIPTION_PAGE,
                            );
                          } else if (appController.iapScreenIndex == 1) {
                            await Get.toNamed(Routes.NEW_IAP_SCREEN);
                          } else if (appController.iapScreenIndex == 2) {
                            Get.toNamed(Routes.SECOUND_IAP_SCREEN);
                          } else if (appController.iapScreenIndex == 3) {
                            Get.toNamed(Routes.THIRD_IAP_SCREEN);
                          } else if (appController.iapScreenIndex == 4) {
                            Get.toNamed(Routes.FORTH_IAP_SCREEN);
                          } else {
                            Get.toNamed(Routes.THIRD_IAP_SCREEN);
                          }
                        },
                        child: Container(
                          // height: 80.h,
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/animation/dimound_animation.gif',
                                height: 35.h,
                                width: 35.w,
                              ),
                              Gap(20.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Unlock All Features',
                                      style: TextStyles.semiBold(16.sp,
                                          fontColor: AppColors.black),
                                    ),
                                    Text(
                                      'Send beautiful invoices. look professional, and build strong relationships with clients',
                                      style: TextStyles.medium(12.sp,
                                          fontColor: AppColors.grey929da9),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(10.w),
                              GestureDetector(
                                onTap: () async {
                                  if (appController.iapScreenIndex == 0) {
                                    Get.toNamed(
                                      Routes.SUBSCRIPTION_PAGE,
                                    );
                                  } else if (appController.iapScreenIndex ==
                                      1) {
                                    await Get.toNamed(Routes.NEW_IAP_SCREEN);
                                  } else if (appController.iapScreenIndex ==
                                      2) {
                                    Get.toNamed(Routes.SECOUND_IAP_SCREEN);
                                  } else if (appController.iapScreenIndex ==
                                      3) {
                                    Get.toNamed(Routes.THIRD_IAP_SCREEN);
                                  } else if (appController.iapScreenIndex ==
                                      4) {
                                    Get.toNamed(Routes.FORTH_IAP_SCREEN);
                                  } else {
                                    Get.toNamed(Routes.THIRD_IAP_SCREEN);
                                  }
                                },
                                child: AnimatedContainer(
                                  width: 100.w,
                                  height: 35.h,
                                  decoration: BoxDecoration(
                                    color: AppColors().dynamicThemeColor,
                                    borderRadius: BorderRadius.circular(50.r),
                                  ),
                                  duration: const Duration(seconds: 2),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Assets.icons.unlock.svg(
                                        height: 15.h,
                                        width: 15.w,
                                      ),
                                      Gap(5.w),
                                      Text(
                                        'Unlock',
                                        style: TextStyles.medium(14.sp,
                                            fontColor: AppColors.white),
                                      ).paddingOnly(top: 2.h),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              Gap(10.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(10.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          'BUSINESS SETTINGS',
                          style: TextStyles.bold(16.sp,
                              fontColor: AppColors.grey929da9),
                        ),
                      ),
                      Gap(12.h),
                      InkWell(
                        onTap: () {
                          controller.isOpenTemplateDesignAndSetting = false;
                          controller.isOpenSecurity = false;
                          controller.isOpenBusinessDetails =
                              !controller.isOpenBusinessDetails;
                          controller.update();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.businessDetails.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Business Details',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  (controller.isOpenBusinessDetails)
                                      ? Icons.keyboard_arrow_down
                                      : Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      if (controller.isOpenBusinessDetails)
                        Column(
                          children: [
                            Gap(1.5.h),
                            InkWell(
                              onTap: controller.openBusinessAddressSheet,
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'Business Address',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            Gap(1.5.h),
                            InkWell(
                              onTap: controller.openBusinessIdentificationSheet,
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'Identification',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            Gap(1.5.h),
                            InkWell(
                              onTap: controller.openBusinessContactDetailSheet,
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'Contact Detail',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            Gap(1.5.h),
                            InkWell(
                              onTap: controller.openBusinessGstDetailSheet,
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  (appController.selectedBusiness != null &&
                                          appController
                                                  .selectedBusiness!
                                                  .annualRevenue!
                                                  .currency!
                                                  .code ==
                                              'USD')
                                      ? 'GST Number'
                                      : 'Tax Number',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            Gap(1.5.h),
                            InkWell(
                              onTap: () {
                                Get.bottomSheet(
                                    const SignatureListBottomsheet(
                                      page: 'Setting',
                                    ),
                                    isScrollControlled: true);
                              },
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'Signature',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                          ],
                        ),
                      (controller.isOpenBusinessDetails) ? Gap(12.h) : Gap(3.h),
                      InkWell(
                        onTap: () {
                          showCurrencyPicker(
                            theme: CurrencyPickerThemeData(
                              backgroundColor: AppColors.white,
                              titleTextStyle: TextStyles.semiBold(16.sp),
                              subtitleTextStyle: TextStyles.medium(15.sp,
                                  fontColor: AppColors.grey929da9),
                              currencySignTextStyle: TextStyles.medium(20.sp),
                              inputDecoration: InputDecoration(
                                border: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.grayDividerColor,
                                  ),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.grayDividerColor,
                                  ),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: AppColors.grayDividerColor,
                                  ),
                                ),
                                labelStyle: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.black,
                                ),
                                helperStyle: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.black,
                                ),
                                floatingLabelStyle: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.black,
                                ),
                                hintText: 'Search Currency',
                                hintStyle: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.grey929da9,
                                ),
                              ),
                            ),
                            context: context,
                            showFlag: true,
                            showCurrencyName: true,
                            showCurrencyCode: true,
                            onSelect: (Currency? currency) async {
                              controller.currency = currency;
                              Get.back();
                              controller.onChangedRevenueCurrency(pl);
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Assets.icons.currency
                                  .svg(
                                      colorFilter: ColorFilter.mode(
                                    AppColors().dynamicThemeColor,
                                    BlendMode.srcIn,
                                  ))
                                  .paddingOnly(right: 16.w),
                              Text(
                                'Country Currency',
                                style: TextStyles.semiBold(16.sp),
                              ),
                              const Spacer(),
                              if (StorageService.getCurrency()?.code != null)
                                Text(
                                  '${appController.currencySymbolOnly} (${StorageService.getCurrency()?.code})',
                                  style: TextStyles.semiBold(
                                    14.sp,
                                    fontColor: AppColors.blueShade2nd,
                                  ),
                                ),
                              Icon(
                                Icons.keyboard_arrow_right,
                                size: 25,
                                color: AppColors().dynamicThemeColor,
                              )
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      InkWell(
                        onTap: controller.onPressedPaymentOptionView,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.paymentOption.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Payment options',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      InkWell(
                        onTap: controller.setTaxData,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.tax.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'TAX Settings',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      // Gap(20.h),
                      // Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //   child: Text(
                      //     'DOCUMENTS',
                      //     style: TextStyles.bold(16.sp,
                      //         fontColor: AppColors.grey929da9),
                      //   ),
                      // ),
                      // Gap(12.h),
                      /*   InkWell(
                        onTap: () {
                          controller.isOpenBusinessDetails = false;
                          controller.isOpenSecurity = false;
                          controller.isOpenTemplateDesignAndSetting =
                              !controller.isOpenTemplateDesignAndSetting;
                          controller.update();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.template.svg()),
                              ),
                              Expanded(
                                flex: 5,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Template design & settings',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  (controller.isOpenTemplateDesignAndSetting)
                                      ? Icons.keyboard_arrow_down
                                      : Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),*/
                      // if (controller.isOpenTemplateDesignAndSetting)
                      //   Column(
                      //     children: [
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: () {
                      //           Get.to(() => const ThemeAndColorView(),
                      //               transition: Transition.cupertino);
                      //           controller.isOpenTemplateDesignAndSetting =
                      //               !controller.isOpenTemplateDesignAndSetting;
                      //           controller.update();
                      //         },
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Theme & Color',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: () {
                      //           Get.to(() => const TempleteAdjustmentView(),
                      //               transition: Transition.cupertino);
                      //           controller.isOpenTemplateDesignAndSetting =
                      //               !controller.isOpenTemplateDesignAndSetting;
                      //           controller.update();
                      //         },
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Template Adjustment',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: () {
                      //           Get.to(() => const CustomLableView(),
                      //               transition: Transition.cupertino);
                      //           controller.isOpenTemplateDesignAndSetting =
                      //               !controller.isOpenTemplateDesignAndSetting;
                      //           controller.update();
                      //         },
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Custom Labels',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: controller.onPressedCurencyAndLanguage,
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Currency & Languages',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: controller.onPressedPredefinedInvoice,
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Predefined Invoice Setting',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: controller.onPressedEstimateSetting,
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Estimate Setting',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       Container(
                      //         height: 40.h,
                      //         alignment: Alignment.centerLeft,
                      //         color: AppColors.white,
                      //         padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //         child: Text(
                      //           'Numbering',
                      //           style: TextStyles.semiBold(16.sp,
                      //               fontColor: AppColors.grey929da9),
                      //         ),
                      //       ),
                      //       Gap(1.5.h),
                      //       InkWell(
                      //         onTap: () {
                      //           Get.to(() => const TextsView(),
                      //               transition: Transition.cupertino);
                      //           controller.isOpenTemplateDesignAndSetting =
                      //               !controller.isOpenTemplateDesignAndSetting;
                      //           controller.update();
                      //         },
                      //         child: Container(
                      //           height: 40.h,
                      //           alignment: Alignment.centerLeft,
                      //           color: AppColors.white,
                      //           padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //           child: Text(
                      //             'Texts',
                      //             style: TextStyles.medium(16.sp,
                      //                 fontColor: AppColors.grey929da9),
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      (controller.isOpenTemplateDesignAndSetting)
                          ? Gap(12.h)
                          : Gap(3.h),
                      // Container(
                      //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                      //   height: 50.h,
                      //   color: AppColors.white,
                      //   child: Row(
                      //     children: [
                      //       Expanded(
                      //         child: Align(
                      //             alignment: Alignment.centerLeft,
                      //             child:
                      //                 Assets.icons.clientCommunication.svg()),
                      //       ),
                      //       Expanded(
                      //         flex: 5,
                      //         child: Align(
                      //           alignment: Alignment.centerLeft,
                      //           child: Text(
                      //             'Client communication',
                      //             style: TextStyles.semiBold(16.sp),
                      //           ),
                      //         ),
                      //       ),
                      //        Expanded(
                      //           child: Align(
                      //         alignment: Alignment.centerRight,
                      //         child: Icon(
                      //           Icons.keyboard_arrow_right,
                      //           size: 25,
                      //           color: AppColors().dynamicThemeColor,
                      //         ),
                      //       ))
                      //     ],
                      //   ),
                      // ),
                      Gap(20.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          'ACCOUNT',
                          style: TextStyles.bold(16.sp,
                              fontColor: AppColors.grey929da9),
                        ),
                      ),
                      Gap(12.h),
                      InkWell(
                        onTap: () {
                          if (StorageService.getRateStatus() == false) {
                            showCommonRatingDialog(
                              onSubmit: (double val) async {
                                Get.back();
                                if (val < 3.0) {
                                  Get.to(() => FeedbackScreen(rating: val));
                                } else {
                                  StorageService.saveRateStatus(true);
                                  // bool isAvailable = await controller
                                  //     .inAppReview
                                  //     .isAvailable();
                                  // if (isAvailable) {
                                  //   await controller.inAppReview
                                  //       .requestReview();
                                  // } else {
                                  controller.inAppReview.openStoreListing(
                                    appStoreId:
                                        Platform.isIOS ? iosId : androidId,
                                  );
                                  // }
                                }
                              },
                              onCancel: (double val) {
                                Get.back();
                              },
                            );
                          } else {
                            appController.showToast('Already rated');
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Icon(
                                    Icons.star_border,
                                    size: 26.sp,
                                    color: AppColors.green,
                                  ) /*Assets.icons.team.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))*/
                                  ,
                                ),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Rating',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      GetBuilder<HomePageController>(builder: (ctrl) {
                        if (StorageService.getSubStatus() == true) {
                          return InkWell(
                            onTap: () {
                              controller.alreadyPurchasedDialog();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              height: 50.h,
                              color: AppColors.white,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 5),
                                        child: Assets.icons.subscription.svg(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        'Subscription',
                                        style: TextStyles.semiBold(16.sp),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                      child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Icon(
                                      Icons.keyboard_arrow_right,
                                      size: 25,
                                      color: AppColors().dynamicThemeColor,
                                    ),
                                  ))
                                ],
                              ),
                            ),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      }),
                      Gap((StorageService.getSubStatus() == true) ? 3.h : 0.h),
                      InkWell(
                        onTap: () {
                          controller.isOpenTemplateDesignAndSetting = false;
                          controller.isOpenBusinessDetails = false;
                          controller.isOpenSecurity = false;
                          controller.update();
                          Get.to(() => const MyTeamPage(),
                              transition: Transition.cupertino);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.team.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'My Team',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      InkWell(
                        onTap: () {
                          controller.isOpenTemplateDesignAndSetting = false;
                          controller.isOpenBusinessDetails = false;
                          controller.isOpenSecurity =
                              !controller.isOpenSecurity;
                          controller.update();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Assets.icons.security.svg(
                                          colorFilter: ColorFilter.mode(
                                        AppColors().dynamicThemeColor,
                                        BlendMode.srcIn,
                                      )),
                                    )),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Security',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  // controller.isOpenSecurity
                                  //     ? Icons.keyboard_arrow_down
                                  //     :
                                  Icons.keyboard_arrow_right, size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      if (controller.isOpenSecurity)
                        Column(
                          children: [
                            Gap(1.5.h),
                            InkWell(
                              onTap: () {
                                if (StorageService.getPin() != '0') {
                                  Get.toNamed(Routes.PRIVACY_PAGE);
                                } else {
                                  Get.toNamed(Routes.PIN_PAGE);
                                }
                                controller.isOpenSecurity =
                                    !controller.isOpenSecurity;
                                controller.update();
                              },
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'App Lock',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            Gap(1.5.h),
                            InkWell(
                              onTap: () async {
                                await Get.to(() => const ChangePasswordView());
                                controller.isOpenSecurity =
                                    !controller.isOpenSecurity;
                                controller.update();
                              },
                              child: Container(
                                height: 40.h,
                                alignment: Alignment.centerLeft,
                                color: AppColors.white,
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Text(
                                  'Change Password',
                                  style: TextStyles.medium(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ),
                            ),
                            // Gap(1.5.h),
                            // InkWell(
                            //   onTap: () {
                            //     Get.to(() =>  TwoStepVerificationView());
                            //     controller.isOpenSecurity =
                            //         !controller.isOpenSecurity;
                            //     controller.update();
                            //   },
                            //   child: Container(
                            //     height: 40.h,
                            //     alignment: Alignment.centerLeft,
                            //     color: AppColors.white,
                            //     padding: EdgeInsets.symmetric(horizontal: 20.w),
                            //     child: Text(
                            //       'Two-step verification',
                            //       style: TextStyles.semiBold(16.sp,
                            //           fontColor: AppColors.grey929da9),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      (controller.isOpenSecurity) ? Gap(12.h) : Gap(3.h),

                      InkWell(
                        onTap: () {
                          Get.to(() => FeedbackScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.icFeedback.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Feedback',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      InkWell(
                        onTap: () {
                          Get.to(() => const TemplateSettingScreenView());
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.template.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Template Customize',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      Gap(3.h),
                      InkWell(
                        onTap: () {
                          Get.to(() => const GetSupportScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          height: 50.h,
                          color: AppColors.white,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Assets.icons.icGetSupport.svg(
                                        colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    ))),
                              ),
                              Expanded(
                                flex: 7,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Get Support',
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.keyboard_arrow_right,
                                  size: 25,
                                  color: AppColors().dynamicThemeColor,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                      // (StorageService.getUserRole() != 'guest')
                      //     ? Column(
                      //         children: [
                      //           Gap(3.h),
                      //           GestureDetector(
                      //             onTap: () {
                      //               FirebaseEvents.setFirebaseEvent(
                      //                   'settings_get_support_event', {});
                      //               Get.to(() => const DeleteBusinessScreen());
                      //             },
                      //             child: Container(
                      //               padding:
                      //                   EdgeInsets.symmetric(horizontal: 20.w),
                      //               height: 50.h,
                      //               color: AppColors.white,
                      //               child: Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: Align(
                      //                         alignment: Alignment.centerLeft,
                      //                         child: Assets
                      //                             .icons.icDeleteBusiness
                      //                             .svg(
                      //                                 color: AppColors.red,
                      //                                 width: 25)),
                      //                   ),
                      //                   Expanded(
                      //                     flex: 7,
                      //                     child: Align(
                      //                       alignment: Alignment.centerLeft,
                      //                       child: Text(
                      //                         'Delete Business Profile',
                      //                         style: TextStyles.semiBold(
                      //                           16.sp,
                      //                           fontColor: AppColors.red,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                   Expanded(
                      //                       child: Align(
                      //                     alignment: Alignment.centerRight,
                      //                     child: Icon(
                      //                       Icons.keyboard_arrow_right,
                      //                       size: 25,
                      //                       color:
                      //                           AppColors().dynamicThemeColor,
                      //                     ),
                      //                   ))
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //           Gap(3.h),
                      //           GestureDetector(
                      //             onTap: () {
                      //               FirebaseEvents.setFirebaseEvent(
                      //                   'settings_delete_account_event', {});
                      //               Get.toNamed(Routes.DELETE_ACCOUNT);
                      //             },
                      //             child: Container(
                      //               padding:
                      //                   EdgeInsets.symmetric(horizontal: 20.w),
                      //               height: 50.h,
                      //               color: AppColors.white,
                      //               child: Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: Align(
                      //                         alignment: Alignment.centerLeft,
                      //                         child: Assets.icons.deleteSetting
                      //                             .svg(width: 25)),
                      //                   ),
                      //                   Expanded(
                      //                     flex: 7,
                      //                     child: Align(
                      //                       alignment: Alignment.centerLeft,
                      //                       child: Text(
                      //                         'Delete My Account',
                      //                         style: TextStyles.semiBold(
                      //                           16.sp,
                      //                           fontColor: AppColors.red,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                   Expanded(
                      //                       child: Align(
                      //                     alignment: Alignment.centerRight,
                      //                     child: Icon(
                      //                       Icons.keyboard_arrow_right,
                      //                       size: 25,
                      //                       color:
                      //                           AppColors().dynamicThemeColor,
                      //                     ),
                      //                   ))
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //           Gap(3.h),
                      //           GestureDetector(
                      //             onTap: () {
                      //               FirebaseEvents.setFirebaseEvent(
                      //                   'settings_log_out_event', {});
                      //               controller.logOutWarningSheet();
                      //               // AuthRepository.logout();
                      //             },
                      //             child: Container(
                      //               padding:
                      //                   EdgeInsets.symmetric(horizontal: 20.w),
                      //               height: 50.h,
                      //               color: AppColors.white,
                      //               child: Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: Align(
                      //                         alignment: Alignment.centerLeft,
                      //                         child: Padding(
                      //                           padding: const EdgeInsets.only(
                      //                               left: 5),
                      //                           child: Assets.icons.logout
                      //                               .svg(width: 20.w),
                      //                         )),
                      //                   ),
                      //                   Expanded(
                      //                     flex: 7,
                      //                     child: Align(
                      //                       alignment: Alignment.centerLeft,
                      //                       child: Text(
                      //                         'Logout',
                      //                         style: TextStyles.semiBold(
                      //                           16.sp,
                      //                           fontColor: AppColors.red,
                      //                         ),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                   Expanded(
                      //                       child: Align(
                      //                     alignment: Alignment.centerRight,
                      //                     child: Icon(
                      //                       Icons.keyboard_arrow_right,
                      //                       size: 25,
                      //                       color:
                      //                           AppColors().dynamicThemeColor,
                      //                     ),
                      //                   ))
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //         ],
                      //       )
                      //     : Column(
                      //         children: [
                      //           Gap(3.h),
                      //           GestureDetector(
                      //             onTap: () {
                      //               FirebaseEvents.setFirebaseEvent(
                      //                   'settings_log_in_event', {});
                      //               Get.toNamed(Routes.REGISTER_PAGE);
                      //             },
                      //             child: Container(
                      //               padding:
                      //                   EdgeInsets.symmetric(horizontal: 20.w),
                      //               height: 50.h,
                      //               color: AppColors.white,
                      //               child: Row(
                      //                 children: [
                      //                   Expanded(
                      //                     child: Align(
                      //                         alignment: Alignment.centerLeft,
                      //                         child: Padding(
                      //                           padding: const EdgeInsets.only(
                      //                               left: 2),
                      //                           child: Image.asset(
                      //                             Assets.icons.login.path,
                      //                             height: 25.h,
                      //                             color: AppColors.green,
                      //                           ),
                      //                         )),
                      //                   ),
                      //                   Expanded(
                      //                     flex: 7,
                      //                     child: Align(
                      //                       alignment: Alignment.centerLeft,
                      //                       child: Text(
                      //                         'Login',
                      //                         style: TextStyles.semiBold(16.sp),
                      //                       ),
                      //                     ),
                      //                   ),
                      //                   Expanded(
                      //                       child: Align(
                      //                     alignment: Alignment.centerRight,
                      //                     child: Icon(
                      //                       Icons.keyboard_arrow_right,
                      //                       size: 25,
                      //                       color:
                      //                           AppColors().dynamicThemeColor,
                      //                     ),
                      //                   ))
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //         ],
                      //       ),

                      Gap(20.sp),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const PrivacyPolicyPage());
                            },
                            child: Text(
                              'Privacy policy',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.grey929da9,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.grey929da9),
                            ),
                          ),
                          Gap(7.w),
                          Text('and',
                              style: TextStyles.semiBold(
                                16.sp,
                                fontColor: AppColors.grey929da9,
                              )),
                          Gap(7.w),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const TermsOfUsePage());
                              // Get.to(() => const CommonWebViewScreen(
                              //       url:
                              //           'https://mintinvoice.blogspot.com/2024/10/terms-and-conditions-last-updated-14-10.html',
                              //     ));
                            },
                            child: Text(
                              'Terms of use',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.grey929da9,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.grey929da9),
                            ),
                          ),
                        ],
                      ),
                      Gap(3.sp),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Version ${controller.version}',
                          style: TextStyles.semiBold(
                            16.sp,
                            fontColor: AppColors.grey929da9,
                          ),
                        ),
                      ),

                      Gap(20.sp)
                    ],
                  ),
                ),
              )
            ],
          ));
    });
  }
}
