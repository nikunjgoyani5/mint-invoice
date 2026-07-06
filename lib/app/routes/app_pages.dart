import 'package:get/get.dart';

import '../modules/business_details_page/bindings/business_details_page_binding.dart';
import '../modules/business_details_page/views/business_details_page_view.dart';
import '../modules/change_password_page/bindings/change_password_page_binding.dart';
import '../modules/change_password_page/views/change_password_page_view.dart';
import '../modules/client_page/bindings/client_page_binding.dart';
import '../modules/client_page/views/client_page_view.dart';
import '../modules/client_report_page/bindings/client_report_page_binding.dart';
import '../modules/client_report_page/views/client_report_page_view.dart';
import '../modules/create_collection_page/bindings/create_collection_page_binding.dart';
import '../modules/create_collection_page/views/create_collection_page_view.dart';
import '../modules/create_delivery_note_page/bindings/create_delivery_note_page_binding.dart';
import '../modules/create_delivery_note_page/views/create_delivery_note_page_view.dart';
import '../modules/create_estimate_page/bindings/create_estimate_page_binding.dart';
import '../modules/create_estimate_page/views/create_estimate_page_view.dart';
import '../modules/create_invoice_page/bindings/create_invoice_page_binding.dart';
import '../modules/create_invoice_page/views/create_invoice_page_view.dart';
import '../modules/create_purchase_list_page/bindings/create_purchase_list_page_binding.dart';
import '../modules/create_purchase_list_page/views/create_purchase_list_page_view.dart';
import '../modules/create_purchase_record_page/bindings/create_purchase_record_page_binding.dart';
import '../modules/create_purchase_record_page/views/create_purchase_record_page_view.dart';
import '../modules/create_purchase_return_page/bindings/create_purchase_return_page_binding.dart';
import '../modules/create_purchase_return_page/views/create_purchase_return_page_view.dart';
import '../modules/create_sales_return_page/bindings/create_sales_return_page_binding.dart';
import '../modules/create_sales_return_page/views/create_sales_return_page_view.dart';
import '../modules/delete_account/bindings/delete_account_binding.dart';
import '../modules/delete_account/views/delete_account_view.dart';
import '../modules/expense_page/bindings/expense_page_binding.dart';
import '../modules/expense_page/views/expense_page_view.dart';
import '../modules/forgot_password_page/bindings/forgot_password_page_binding.dart';
import '../modules/forgot_password_page/views/forgot_password_page_view.dart';
import '../modules/fouth_ipa_screen/bindings/fourth_ipa_screen_bindings.dart';
import '../modules/fouth_ipa_screen/views/fourth_ipa_screen_view.dart';
import '../modules/gst_report_page/bindings/gst_report_page_binding.dart';
import '../modules/gst_report_page/views/gst_report_page_view.dart';
import '../modules/home_page/bindings/home_page_binding.dart';
import '../modules/home_page/views/home_page_view.dart';
import '../modules/intro_screen/bindings/intro_screen_binding.dart';
import '../modules/intro_screen/views/intro_screen_view.dart';
import '../modules/inventory_page/bindings/inventory_page_binding.dart';
import '../modules/inventory_page/views/inventory_page_view.dart';
import '../modules/inventory_report_screen/bindings/inventory_report_screen_binding.dart';
import '../modules/inventory_report_screen/views/inventory_report_screen_view.dart';
import '../modules/invoice_tracker/bindings/invoice_tracker_binding.dart';
import '../modules/invoice_tracker/views/invoice_tracker_view.dart';
import '../modules/items_report_page/bindings/items_report_page_binding.dart';
import '../modules/items_report_page/views/items_report_page_view.dart';
import '../modules/login_page/bindings/login_page_binding.dart';
import '../modules/login_page/views/login_page_view.dart';
import '../modules/loss_report_page/bindings/loss_report_page_binding.dart';
import '../modules/loss_report_page/views/loss_report_page_view.dart';
import '../modules/new_iap_screen/bindings/new_iap_screen_binding.dart';
import '../modules/new_iap_screen/views/new_iap_screen_view.dart';
import '../modules/notification_page/bindings/notification_page_binding.dart';
import '../modules/notification_page/views/notification_page_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/payment_info_page/bindings/payment_info_page_binding.dart';
import '../modules/payment_info_page/views/payment_info_page_view.dart';
import '../modules/payment_out/bindings/payment_out_binding.dart';
import '../modules/payment_out/views/payment_out_view.dart';
import '../modules/payment_report_page/bindings/payment_report_page_binding.dart';
import '../modules/payment_report_page/views/payment_report_page_view.dart';
import '../modules/pin_page/bindings/pin_page_binding.dart';
import '../modules/pin_page/views/pin_page_view.dart';
import '../modules/preview_page/bindings/preview_page_binding.dart';
import '../modules/preview_page/views/preview_page_view.dart';
import '../modules/privacy_page/bindings/privacy_page_binding.dart';
import '../modules/privacy_page/views/privacy_page_view.dart';
import '../modules/product_create_page/bindings/product_create_page_binding.dart';
import '../modules/product_create_page/views/product_create_page_view.dart';
import '../modules/product_list_page/bindings/product_list_page_binding.dart';
import '../modules/product_list_page/views/product_list_page_view.dart';
import '../modules/purchase_list_page/bindings/purchase_list_page_binding.dart';
import '../modules/purchase_list_page/views/purchase_list_page_view.dart';
import '../modules/purchase_return_page/bindings/purchase_return_page_binding.dart';
import '../modules/purchase_return_page/views/purchase_return_page_view.dart';
import '../modules/quick_report/bindings/quick_report_binding.dart';
import '../modules/quick_report/views/quick_report_view.dart';
import '../modules/quick_report_draft_screen/bindings/quick_report_draft_screen_binding.dart';
import '../modules/quick_report_draft_screen/views/quick_report_draft_screen_view.dart';
import '../modules/quick_report_history_screen/bindings/quick_report_history_screen_binding.dart';
import '../modules/quick_report_history_screen/views/quick_report_history_screen_view.dart';
import '../modules/register_page/bindings/register_page_binding.dart';
import '../modules/register_page/views/register_page_view.dart';
import '../modules/reset_password_page/bindings/reset_password_page_binding.dart';
import '../modules/reset_password_page/views/reset_password_page_view.dart';
import '../modules/sales_report_page/bindings/sales_report_page_binding.dart';
import '../modules/sales_report_page/views/sales_report_page_view.dart';
import '../modules/sales_return_page/bindings/sales_return_page_binding.dart';
import '../modules/sales_return_page/views/sales_return_page_view.dart';
import '../modules/secound_iap_screen/bindings/secound_iap_screen_binding.dart';
import '../modules/secound_iap_screen/views/secound_iap_screen_view.dart';
import '../modules/service_create_collection_page/bindings/service_create_collection_page_binding.dart';
import '../modules/service_create_collection_page/views/service_create_collection_page_view.dart';
import '../modules/service_create_page/bindings/service_create_page_binding.dart';
import '../modules/service_create_page/views/service_create_page_view.dart';
import '../modules/service_list_page/bindings/service_list_page_binding.dart';
import '../modules/service_list_page/views/service_list_page_view.dart';
import '../modules/settings_page/bindings/settings_page_binding.dart';
import '../modules/settings_page/views/settings_page_view.dart';
import '../modules/signature_page/bindings/signature_page_binding.dart';
import '../modules/signature_page/views/signature_page_view.dart';
import '../modules/splash_page/bindings/splash_page_binding.dart';
import '../modules/splash_page/views/splash_page_view.dart';
import '../modules/subscription_page/bindings/subscription_page_binding.dart';
import '../modules/subscription_page/views/subscription_page_view.dart';
import '../modules/supplier_page/bindings/supplier_page_binding.dart';
import '../modules/supplier_page/views/supplier_page_view.dart';
import '../modules/template_setting_screen/bindings/template_setting_screen_binding.dart';
import '../modules/template_setting_screen/views/template_setting_screen_view.dart';
import '../modules/third_iap_screen/bindings/third_iap_screen_binding.dart';
import '../modules/third_iap_screen/views/third_iap_screen_view.dart';
import '../modules/verification_page_view/bindings/verification_page_view_binding.dart';
import '../modules/verification_page_view/views/verification_page_view_view.dart';

// ignore_for_file: constant_identifier_names

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_PAGE;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN_PAGE,
      transition: Transition.cupertino,
      page: () => const LoginPageView(),
      binding: LoginPageBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER_PAGE,
      transition: Transition.cupertino,
      page: () => const RegisterPageView(),
      binding: RegisterPageBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD_PAGE,
      transition: Transition.cupertino,
      page: () => const ForgotPasswordPageView(),
      binding: ForgotPasswordPageBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD_PAGE,
      transition: Transition.cupertino,
      page: () => const ResetPasswordPageView(),
      binding: ResetPasswordPageBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD_PAGE,
      transition: Transition.cupertino,
      page: () => const ChangePasswordPageView(),
      binding: ChangePasswordPageBinding(),
    ),
    GetPage(
      name: _Paths.VERIFICATION_PAGE_VIEW,
      transition: Transition.cupertino,
      page: () => const VerificationPageViewView(),
      binding: VerificationPageViewBinding(),
    ),
    GetPage(
      name: _Paths.HOME_PAGE,
      page: () => const HomePageView(),
      binding: HomePageBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_PAGE,
      transition: Transition.fadeIn,
      page: () => const SplashPageView(),
      binding: SplashPageBinding(),
    ),
    GetPage(
      name: _Paths.BUSINESS_DETAILS_PAGE,
      page: () => const BusinessDetailsPageView(),
      binding: BusinessDetailsPageBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_INVOICE_PAGE,
      page: () => const CreateInvoicePageView(),
      binding: CreateInvoicePageBinding(),
    ),
    GetPage(
        name: _Paths.PRODUCT_LIST_PAGE,
        page: () => const ProductListPageView(),
        binding: ProductListPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.PRODUCT_CREATE_PAGE,
      page: () => const ProductCreatePageView(),
      binding: ProductCreatePageBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_COLLECTION_PAGE,
      page: () => const CreateCollectionPageView(),
      binding: CreateCollectionPageBinding(),
    ),
    GetPage(
        name: _Paths.SERVICE_LIST_PAGE,
        page: () => const ServiceListPageView(),
        binding: ServiceListPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.SERVICE_CREATE_PAGE,
      page: () => const ServiceCreatePageView(),
      binding: ServiceCreatePageBinding(),
    ),
    GetPage(
      name: _Paths.SERVICE_CREATE_COLLECTION_PAGE,
      page: () => const ServiceCreateCollectionPageView(),
      binding: ServiceCreateCollectionPageBinding(),
    ),
    GetPage(
        name: _Paths.SIGNATURE_PAGE,
        page: () => const SignaturePageView(),
        binding: SignaturePageBinding(),
        transition: Transition.downToUp),
    GetPage(
        name: _Paths.PAYMENT_INFO_PAGE,
        page: () => const PaymentInfoPageView(),
        binding: PaymentInfoPageBinding(),
        transition: Transition.downToUp),
    GetPage(
        name: _Paths.SETTINGS_PAGE,
        page: () => const SettingsPageView(),
        binding: SettingsPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.CREATE_DELIVERY_NOTE_PAGE,
      page: () => const CreateDeliveryNotePageView(),
      binding: CreateDeliveryNotePageBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_ESTIMATE_PAGE,
      page: () => const CreateEstimatePageView(),
      binding: CreateEstimatePageBinding(),
    ),
    GetPage(
        name: _Paths.CREATE_PURCHASE_RECORD_PAGE,
        page: () => const CreatePurchaseRecordPageView(),
        binding: CreatePurchaseRecordPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.EXPENSE_PAGE,
        page: () => const ExpensePageView(),
        binding: ExpensePageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.CLIENT_PAGE,
        page: () => const ClientPageView(),
        binding: ClientPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.INVOICE_TRACKER,
      page: () => const InvoiceTrackerView(),
      binding: InvoiceTrackerBinding(),
    ),
    GetPage(
        name: _Paths.PAYMENT_OUT,
        page: () => const PaymentOutView(),
        binding: PaymentOutBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.PURCHASE_RETURN_PAGE,
        page: () => const PurchaseReturnPageView(),
        binding: PurchaseReturnPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.CREATE_PURCHASE_RETURN_PAGE,
      page: () => const CreatePurchaseReturnPageView(),
      binding: CreatePurchaseReturnPageBinding(),
    ),
    GetPage(
        name: _Paths.PURCHASE_LIST_PAGE,
        page: () => const PurchaseListPageView(),
        binding: PurchaseListPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.CREATE_PURCHASE_LIST_PAGE,
      page: () => const CreatePurchaseListPageView(),
      binding: CreatePurchaseListPageBinding(),
    ),
    GetPage(
        name: _Paths.PREVIEW_PAGE,
        page: () => const PreviewPageView(),
        binding: PreviewPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.SUPPLIER_PAGE,
        page: () => const SupplierPageView(),
        binding: SupplierPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.SALES_REPORT_PAGE,
        page: () => const SalesReportPageView(),
        binding: SalesReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.PAYMENT_REPORT_PAGE,
        page: () => const PaymentReportPageView(),
        binding: PaymentReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.CLIENT_REPORT_PAGE,
        page: () => const ClientReportPageView(),
        binding: ClientReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.ITEMS_REPORT_PAGE,
        page: () => const ItemsReportPageView(),
        binding: ItemsReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.LOSS_REPORT_PAGE,
        page: () => const LossReportPageView(),
        binding: LossReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.PIN_PAGE,
      page: () => const PinView(),
      binding: PinPageBinding(),
    ),
    GetPage(
        name: _Paths.PRIVACY_PAGE,
        page: () => const PrivacyPageView(),
        binding: PrivacyPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.GST_REPORT_PAGE,
        page: () => const GstReportPageView(),
        binding: GstReportPageBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.QUICK_REPORT,
        page: () => const QuickReportView(),
        binding: QuickReportBinding(),
        transition: Transition.cupertino),
    GetPage(
        name: _Paths.QUICK_REPORT_HISTORY_SCREEN,
        page: () => const QuickReportHistoryScreenView(),
        binding: QuickReportHistoryScreenBinding(),
        transition: Transition.downToUp),
    GetPage(
        name: _Paths.QUICK_REPORT_DRAFT_SCREEN,
        page: () => const QuickReportDraftScreenView(),
        binding: QuickReportDraftScreenBinding(),
        transition: Transition.cupertino),
    GetPage(
      name: _Paths.INVENTORY_REPORT_SCREEN,
      page: () => const InventoryReportScreenView(),
      binding: InventoryReportScreenBinding(),
    ),
    GetPage(
      name: _Paths.INTRO_SCREEN,
      page: () => const IntroScreenView(),
      transition: Transition.cupertino,
      binding: IntroScreenBinding(),
    ),
    GetPage(
      name: _Paths.INVENTORY_PAGE,
      page: () => const InventoryPageView(),
      binding: InventoryPageBinding(),
    ),
    GetPage(
      name: _Paths.SUBSCRIPTION_PAGE,
      page: () => const SubscriptionPageView(),
      transition: Transition.cupertino,
      binding: SubscriptionPageBinding(),
    ),
    GetPage(
      name: _Paths.DELETE_ACCOUNT,
      page: () => const DeleteAccountView(),
      binding: DeleteAccountBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_PAGE,
      page: () => const NotificationPageView(),
      binding: NotificationPageBinding(),
    ),
    GetPage(
      name: _Paths.SALES_RETURN_PAGE,
      page: () => const SalesReturnPageView(),
      binding: SalesReturnPageBinding(),
    ),
    GetPage(
      name: _Paths.NEW_IAP_SCREEN,
      page: () => const NewIapScreenView(),
      binding: NewIapScreenBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_SALES_RETURN_PAGE,
      page: () => const CreateSalesReturnPageView(),
      binding: CreateSalesReturnPageBinding(),
    ),
    GetPage(
      name: _Paths.TEMPLATE_SETTING_SCREEN,
      page: () => const TemplateSettingScreenView(),
      binding: TemplateSettingScreenBinding(),
    ),
    // GetPage(
    //   name: _Paths.LIVE_TEMPLATE_SETTING_SCREEN,
    //   page: () =>  LiveTemplateSettingScreenView(),
    //   binding: LiveTemplateSettingScreenBinding(),
    // ),
    GetPage(
      name: _Paths.SECOUND_IAP_SCREEN,
      page: () => const SecoundIapScreenView(),
      binding: SecoundIapScreenBinding(),
    ),
    GetPage(
      name: _Paths.THIRD_IAP_SCREEN,
      page: () => const ThirdIapScreenView(),
      binding: ThirdIapScreenBinding(),
    ),
    GetPage(
      name: _Paths.FORTH_IAP_SCREEN,
      page: () => const FourthIpaScreenView(),
      binding: FourthIapScreenBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
  ];
}
