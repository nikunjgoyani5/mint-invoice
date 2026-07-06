// ignore_for_file: must_be_immutable

import 'package:audioplayers/audioplayers.dart';
import 'package:in_app_review/in_app_review.dart';
import '../../data/ads_service/ad_label.dart';
import '../../data/ads_service/ads_service.dart';
import '../../service/in_app_purchase_rc.dart';
import '../../theme/common_widget/common_rating_dialog.dart';
import '../../theme/common_widget/guest_alert_dailoge.dart';
import '../../utils/firebase_events.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../exports.dart';
import '../../../main.dart';
import '../../service/money_formatter.dart';
import '../../theme/common_widget/status_label.dart';
import '../../utils/file_store_local_storage_utils.dart';
import '../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../create_purchase_record_page/views/create_purchase_record_page_view.dart';
import '../home_page/controllers/home_page_controller.dart';
import '../new_iap_screen/views/discount_offer_screen.dart';
import '../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../live_template_setting_screen/views/live_template_setting_screen_view.dart';
import '../payment_out/controllers/payment_out_controller.dart';
import '../purchase_list_page/controllers/purchase_list_page_controller.dart';
import '../purchase_return_page/controllers/purchase_return_page_controller.dart';
import '../sales_return_page/controllers/sales_return_page_controller.dart';
import '../settings_page/views/feedback/feedback_screen.dart';
import 'option_bottomsheet_view.dart';
import 'package:no_screenshot/no_screenshot.dart';

class CommonPreviewUpdateDeleteView extends StatefulWidget {
  final String? pageType;
  final String? typeNumber;
  final DateTime? issuedate;
  final DateTime? dueDate;
  final String? clientName;
  final String? totalAmount;
  final String? dueAmount;
  final String? status;
  final String? templateUrl;
  final bool fromCreate;
  var typesData;
  String? invoiceUrl;
  final File? docFile;

  CommonPreviewUpdateDeleteView({
    super.key,
    this.pageType,
    this.typeNumber,
    this.issuedate,
    this.clientName,
    this.totalAmount,
    this.dueAmount,
    this.status,
    this.dueDate,
    required this.fromCreate,
    this.typesData,
    required this.templateUrl,
    this.invoiceUrl,
    this.docFile,
  });

  @override
  State<CommonPreviewUpdateDeleteView> createState() =>
      _CommonPreviewUpdateDeleteViewState();
}

class _CommonPreviewUpdateDeleteViewState
    extends State<CommonPreviewUpdateDeleteView> {
  NoScreenshot noScreenshot = NoScreenshot.instance;
  late HomePageController homePageController;
  late PurchaseListPageController purchaseListPageController;
  late PaymentOutController paymentOutPageController;
  late CreatePurchaseRecordPageController purchaseRecordPageController;
  late PurchaseReturnPageController purchaseReturnPageController;
  late SalesReturnPageController salesReturnPageController;
  final AudioPlayer audioPlayer = AudioPlayer();
  final InAppReview inAppReview = InAppReview.instance;

  Map<String, dynamic>? receivedData;

  File? receivedFile;
  int? receivedTemplateId;
  String? url;

  initializeController() async {
    if (widget.pageType == 'Invoice' ||
        widget.pageType == 'Estimate' ||
        widget.pageType == 'Delivery') {
      homePageController = Get.find();
    } else if (widget.pageType == 'Purchase List') {
      purchaseListPageController = Get.find();
    } else if (widget.pageType == 'Purchase') {
      if (Get.isRegistered<CreatePurchaseRecordPageController>()) {
        purchaseRecordPageController = Get.find();
      } else {
        purchaseRecordPageController =
            Get.put(CreatePurchaseRecordPageController());
      }
    } else if (widget.pageType == 'Purchase Return') {
      purchaseReturnPageController = Get.find();
    } else if (widget.pageType?.toLowerCase() == 'sales return') {
      salesReturnPageController = Get.find<SalesReturnPageController>();
    }
    if (widget.fromCreate) {
      // await audioPlayer.play(AssetSource('audio/create_success.wav'));
      if (StorageService.getRateStatus() == false) {
        appController.moduleCreateCount++;
        log('MODULE CREATE COUNT = = = ${appController.moduleCreateCount}');
        if (getLength() == 1) {
          appController.moduleCreateCount = 0;
          showCommonRatingDialog(
            onSubmit: (double val) async {
              if (Get.isSnackbarOpen) {
                Get.back();
              }
              Get.back();
              if (val < 3.0) {
                Get.to(() => FeedbackScreen(rating: val));
              } else {
                // bool isAvailable = await inAppReview.isAvailable();
                // if (isAvailable) {
                //   await inAppReview.requestReview();
                // } else {
                inAppReview.openStoreListing(
                  appStoreId: Platform.isIOS ? iosId : androidId,
                );
                // }
              }
            },
            onCancel: (double val) {
              if (Get.isSnackbarOpen) {
                Get.back();
              }
              Get.back();
            },
          );
        }
        if (appController.moduleCreateCount == 3) {
          appController.moduleCreateCount = 0;
          showCommonRatingDialog(
            onSubmit: (double val) async {
              if (Get.isSnackbarOpen) {
                Get.back();
              }
              Get.back();
              if (val < 3.0) {
                Get.to(() => FeedbackScreen(rating: val));
              } else {
                StorageService.saveRateStatus(true);
                // bool isAvailable = await inAppReview.isAvailable();
                // if (isAvailable) {
                //   await inAppReview.requestReview();
                // } else {
                inAppReview.openStoreListing(
                  appStoreId: Platform.isIOS ? iosId : androidId,
                );
                // }
              }
            },
            onCancel: (double val) {
              if (Get.isSnackbarOpen) {
                Get.back();
              }
              Get.back();
            },
          );
        }
      }
    }
  }

  @override
  void initState() {
    FirebaseEvents.setFirebaseEvent('common_preview_update_screen', {});
    initializeController();
    if (subActive != true) {
      noScreenshot.screenshotOff();
    } else {
      noScreenshot.screenshotOn();
    }
    super.initState();
  }

  @override
  void dispose() {
    audioPlayer.stop();
    audioPlayer.dispose();
    HomePageController homeController = Get.find();
    homeController.getAllDashboardData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
    if (subActive != true) {
      noScreenshot.screenshotOff();
    } else {
      noScreenshot.screenshotOn();
    }
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Scaffold(
      bottomNavigationBar: Container(
        height: 80.h,
        width: Get.width,
        color: AppColors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                flex: 2,
                child: CommonButton(
                  onPressed: () async {
                    FirebaseEvents.setFirebaseEvent(
                        'invoice_preview_edit_event', {});
                    await adService.showInterAds(() {
                      if (widget.pageType == 'Invoice') {
                        Get.toNamed(
                          Routes.CREATE_INVOICE_PAGE,
                          arguments: [
                            widget.typesData,
                            false,
                            null,
                            receivedTemplateId
                          ],
                        );
                      } else if (widget.pageType == 'Estimate') {
                        Get.toNamed(Routes.CREATE_ESTIMATE_PAGE,
                            arguments: [widget.typesData, receivedTemplateId]);
                      } else if (widget.pageType == 'Delivery') {
                        Get.toNamed(
                          Routes.CREATE_DELIVERY_NOTE_PAGE,
                          arguments: [
                            widget.typesData,
                            false,
                            receivedTemplateId
                          ],
                        );
                      } else if (widget.pageType == 'Purchase List') {
                        Get.toNamed(Routes.CREATE_PURCHASE_LIST_PAGE,
                            arguments: widget.typesData);
                      } else if (widget.pageType == 'Debit Note') {
                        Get.toNamed(Routes.CREATE_DEBIT_NOTE_PAGE,
                            arguments: widget.typesData);
                      }
                      /*else if (widget.pageType == 'Payment Out') {
                    Get.to(() => CreatePaymentOutView(
                          paymentOutData: widget.typesData,
                        ));
                  }*/
                      else if (widget.pageType == 'Purchase') {
                        purchaseRecordPageController.selectedProducts.clear();
                        purchaseRecordPageController.update();
                        Get.to(() => PurchaseRecordCreateView(
                              convertFromEstimate: false,
                              argData: widget.typesData,
                              receivedTemplateId: receivedTemplateId,
                            ));
                      } else if (widget.pageType == 'Purchase Return') {
                        Get.toNamed(Routes.CREATE_PURCHASE_RETURN_PAGE,
                            arguments: [widget.typesData, receivedTemplateId]);
                      } else if (widget.pageType?.toLowerCase() ==
                          'sales return') {
                        Get.toNamed(Routes.CREATE_SALES_RETURN_PAGE,
                            arguments: widget.typesData);
                      }
                    }, AdsLabel.editPreviewIntrestitial);
                  },
                  color: AppColors.grayDividerColor,
                  radius: 10,
                  widget: Text(
                    'Edit',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.black),
                  ),
                ),
              ),
              Gap(10.w),
              Expanded(
                flex: 3,
                child: CommonButton(
                  onPressed: () {
                    log('SHARE URL = = = ${url ?? widget.invoiceUrl}');
                    log('Get Invoice :- ${StorageService.getWithoutIAPUsingFeatureCount()}');
                    FirebaseEvents.setFirebaseEvent(
                        'invoice_preview_share_event', {});
                    if (appController.isUserGuest) {
                      showGuestAlertDailoge();
                    } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                        appController.withoutIAPUsingFeatureCount) {
                      FileStoreLocalStorageUtils.shareReport(
                          context,
                          (url == null) ? widget.invoiceUrl ?? '' : url ?? '',
                          pl,
                          'Share');
                      appController.updateUserWithoutUsingIAPFeatureCount();
                    } else if (isFree) {
                      FileStoreLocalStorageUtils.shareReport(
                          context,
                          (url == null) ? widget.invoiceUrl ?? '' : url ?? '',
                          pl,
                          'Share');
                    } else {
                      if (subActive ?? false) {
                        FileStoreLocalStorageUtils.shareReport(
                            context,
                            (url == null) ? widget.invoiceUrl ?? '' : url ?? '',
                            pl,
                            'Share');
                      } else {
                        // FileStoreLocalStorageUtils.shareReport(
                        //     context,
                        //     (url == null) ? widget.invoiceUrl ?? '' : url ?? '',
                        //     pl,
                        //     'Share');
                        Get.to(() => const SendInvoiceIapScreen(
                              page: 'Send',
                            ));
                      }
                    }
                  },
                  color: AppColors.green,
                  radius: 10,
                  widget: Text(
                    'Send ${widget.pageType == 'Delivery' ? 'Delivery Note' : widget.pageType ?? 'Invoice'}',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                ),
              )
              // BottomBarWidget(
              //   onPressed: () {
              //     FirebaseEvents.setFirebaseEvent(
              //         'invoice_preview_whatsapp_send_event', {});
              //     if (widget.templateUrl != null &&
              //         widget.templateUrl!.isNotEmpty) {
              //       if (appController.isUserGuest) {
              //         showGuestAlertDailoge();
              //       } else if (isFree) {
              //         if (Platform.isIOS) {
              //           FileStoreLocalStorageUtils.shareReport(
              //               context, widget.invoiceUrl ?? '', pl, 'Share');
              //         } else {
              //           FileStoreLocalStorageUtils.shareByWhatsapp(
              //               context, widget.invoiceUrl ?? '', pl);
              //         }
              //       } else {
              //         if (subActive ?? false) {
              //           if (Platform.isIOS) {
              //             FileStoreLocalStorageUtils.shareReport(
              //                 context, widget.invoiceUrl ?? '', pl, 'Share');
              //           } else {
              //             FileStoreLocalStorageUtils.shareByWhatsapp(
              //                 context, widget.invoiceUrl ?? '', pl);
              //           }
              //         } else {
              //           if (appController.isShowNewIAP == true) {
              //             // Get.toNamed(Routes.NEW_IAP_SCREEN);
              //             Get.to(() => const SendInvoiceIapScreen(
              //                   page: 'Send',
              //                 ));
              //           } else {
              //             Get.toNamed(
              //               Routes.SUBSCRIPTION_PAGE,
              //             );
              //           }
              //         }
              //       }
              //     }
              //   },
              //   assets:
              //       Assets.icons.icWhatsappGray.svg(height: 28.h, width: 28.w),
              //   title: 'Send',
              // ),
              // VerticalDivider(
              //   indent: 16,
              //   endIndent: 16,
              //   color: AppColors.grey929da9.withOpacity(0.2),
              // ),
              // BottomBarWidget(
              //   onPressed: () {
              //     FirebaseEvents.setFirebaseEvent(
              //         'invoice_preview_share_event', {});
              //     if (appController.isUserGuest) {
              //       showGuestAlertDailoge();
              //     } else if (isFree) {
              //       FileStoreLocalStorageUtils.shareReport(
              //           context, widget.invoiceUrl ?? '', pl, 'Share');
              //     } else {
              //       if (subActive ?? false) {
              //         FileStoreLocalStorageUtils.shareReport(
              //             context, widget.invoiceUrl ?? '', pl, 'Share');
              //       } else {
              //         if (appController.isShowNewIAP == true) {
              //           // Get.toNamed(Routes.NEW_IAP_SCREEN);
              //           Get.to(() => const SendInvoiceIapScreen(
              //                 page: 'Send',
              //               ));
              //         } else {
              //           Get.toNamed(
              //             Routes.SUBSCRIPTION_PAGE,
              //           );
              //         }
              //       }
              //     }
              //   },
              //   assets: Assets.icons.icShareGray.svg(height: 28.h, width: 28.w),
              //   title: 'Share',
              // ),
              // VerticalDivider(
              //   indent: 16,
              //   endIndent: 16,
              //   color: AppColors.grey929da9.withOpacity(0.2),
              // ),
              // BottomBarWidget(
              //   onPressed: () {
              //     FirebaseEvents.setFirebaseEvent(
              //         'invoice_preview_print_event', {});
              //     if (appController.isUserGuest) {
              //       showGuestAlertDailoge();
              //     } else if (isFree) {
              //       FileStoreLocalStorageUtils.printPdf(
              //           context: context,
              //           reportURL: widget.invoiceUrl ?? '',
              //           btnType: 'Share',
              //           pl: pl);
              //     } else {
              //       if (subActive ?? false) {
              //         FileStoreLocalStorageUtils.printPdf(
              //             context: context,
              //             reportURL: widget.invoiceUrl ?? '',
              //             btnType: 'Share',
              //             pl: pl);
              //       } else {
              //         if (appController.isShowNewIAP == true) {
              //           // Get.toNamed(Routes.NEW_IAP_SCREEN);
              //           Get.to(() => const SendInvoiceIapScreen(
              //                 page: 'Print',
              //               ));
              //         } else {
              //           Get.toNamed(
              //             Routes.SUBSCRIPTION_PAGE,
              //           );
              //         }
              //       }
              //     }
              //   },
              //   assets: Assets.icons.icPrinterGray.svg(height: 28.h, width: 28.w),
              //   title: 'Print',
              // ),
              // VerticalDivider(
              //   indent: 16,
              //   endIndent: 16,
              //   color: AppColors.grey929da9.withOpacity(0.2),
              // ),
              // BottomBarWidget(
              //   onPressed: () {
              //     FirebaseEvents.setFirebaseEvent(
              //         'invoice_preview_download_event', {});
              //     if (widget.templateUrl != null &&
              //         widget.templateUrl!.isNotEmpty) {
              //       if (appController.isUserGuest) {
              //         showGuestAlertDailoge();
              //       } else if (isFree) {
              //         FileStoreLocalStorageUtils.openDownloadedFile(
              //             context, widget.invoiceUrl!, pl);
              //       } else {
              //         if (subActive ?? false) {
              //           FileStoreLocalStorageUtils.openDownloadedFile(
              //               context, widget.invoiceUrl!, pl);
              //         } else {
              //           if (appController.isShowNewIAP == true) {
              //             // Get.toNamed(Routes.NEW_IAP_SCREEN);
              //             Get.to(() => const SendInvoiceIapScreen(
              //                   page: 'Download',
              //                 ));
              //           } else {
              //             Get.toNamed(
              //               Routes.SUBSCRIPTION_PAGE,
              //             );
              //           }
              //         }
              //       }
              //     } else {}
              //   },
              //   assets:
              //       Assets.icons.icDownloadGray.svg(height: 28.h, width: 28.w),
              //   title: 'Download',
              // ),
              // VerticalDivider(
              //   indent: 16,
              //   endIndent: 16,
              //   color: AppColors.grey929da9.withOpacity(0.2),
              // ),
              // BottomBarWidget(
              //   onPressed: () async {
              //     FirebaseEvents.setFirebaseEvent(
              //         'invoice_preview_edit_event', {});
              //     await adService.showInterAds(() {
              //       Get.back();
              //       if (widget.pageType == 'Invoice') {
              //         Get.toNamed(
              //           Routes.CREATE_INVOICE_PAGE,
              //           arguments: [
              //             widget.typesData,
              //             false,
              //             null,
              //             receivedTemplateId
              //           ],
              //         );
              //       } else if (widget.pageType == 'Estimate') {
              //         Get.toNamed(Routes.CREATE_ESTIMATE_PAGE,
              //             arguments: [widget.typesData, receivedTemplateId]);
              //       } else if (widget.pageType == 'Delivery') {
              //         Get.toNamed(
              //           Routes.CREATE_DELIVERY_NOTE_PAGE,
              //           arguments: [widget.typesData, false, receivedTemplateId],
              //         );
              //       } else if (widget.pageType == 'Purchase List') {
              //         Get.toNamed(Routes.CREATE_PURCHASE_LIST_PAGE,
              //             arguments: widget.typesData);
              //       } else if (widget.pageType == 'Debit Note') {
              //         Get.toNamed(Routes.CREATE_DEBIT_NOTE_PAGE,
              //             arguments: widget.typesData);
              //       }
              //       /*else if (widget.pageType == 'Payment Out') {
              //       Get.to(() => CreatePaymentOutView(
              //             paymentOutData: widget.typesData,
              //           ));
              //     }*/
              //       else if (widget.pageType == 'Purchase') {
              //         purchaseRecordPageController.selectedProducts.clear();
              //         purchaseRecordPageController.update();
              //         Get.to(() => PurchaseRecordCreateView(
              //               convertFromEstimate: false,
              //               argData: widget.typesData,
              //               receivedTemplateId: receivedTemplateId,
              //             ));
              //       } else if (widget.pageType == 'Purchase Return') {
              //         Get.toNamed(Routes.CREATE_PURCHASE_RETURN_PAGE,
              //             arguments: [widget.typesData, receivedTemplateId]);
              //       } else if (widget.pageType?.toLowerCase() == 'sales return') {
              //         Get.toNamed(Routes.CREATE_SALES_RETURN_PAGE,
              //             arguments: widget.typesData);
              //       }
              //     }, AdsLabel.editPreviewIntrestitial);
              //   },
              //   assets: Assets.icons.icEditGray.svg(height: 28.h, width: 28.w),
              //   title: 'Edit',
              // ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          child: Center(child: Assets.icons.backArrow.svg()),
          onTap: () async {
            await adService.showInterAds(() async {
              Get.back();
              if (!StorageService.getShowFirstGenerateIAP()) {
                StorageService.saveShowFirstGenerateIAP(true);
                if (subActive == false) {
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
                }
              } else if (appController.generateBackOfferCount != 0) {
                appController.generateBackOfferCount--;
                if (subActive == false) {
                  if (RevenueCatService
                          .silverYearlyPackage?.introductoryPrice !=
                      null) {
                    Get.to(() => const DiscountOfferScreen(
                          page: 'Home',
                        ));
                  } else {
                    Get.back();
                  }
                }
              }
            }, AdsLabel.backIntrestitial);
          },
        ),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.pageType == 'Invoice'
                  ? 'Invoice / Bill'
                  : widget.pageType == 'Estimate'
                      ? 'Estimate / Bill'
                      : widget.pageType == 'Delivery'
                          ? 'Delivery / Bill'
                          : widget.pageType == 'Purchase'
                              ? 'Purchase Record / Bill'
                              : widget.pageType == 'Payment Out'
                                  ? 'Payment Out / Bill'
                                  : widget.pageType == 'Purchase Return'
                                      ? 'Purchase Return / Bill'
                                      : widget.pageType == 'Debit Note'
                                          ? 'Delivery Note / Bill'
                                          : widget.pageType == 'Purchase List'
                                              ? 'Purchase Order / Bill'
                                              : widget.pageType
                                                          ?.toLowerCase() ==
                                                      'sales return'
                                                  ? 'Sales Return / Bill'
                                                  : 'Invoice / Bill',
              style: TextStyles.bold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
            Text(
              widget.pageType == 'Invoice'
                  ? 'Invoice Name : ${widget.typeNumber ?? '05'}'
                  : widget.pageType == 'Estimate'
                      ? 'Estimate Number : ${widget.typeNumber ?? '05'}'
                      : widget.pageType == 'Delivery'
                          ? 'Delivery Number : ${widget.typeNumber ?? '05'}'
                          : widget.pageType == 'Purchase'
                              ? 'Purchase Record Number : ${widget.typeNumber ?? '05'}'
                              : widget.pageType == 'Payment Out'
                                  ? 'Payment Out Number : ${widget.typeNumber ?? '05'}'
                                  : widget.pageType == 'Purchase Return'
                                      ? 'Purchase Return Number : ${widget.typeNumber ?? '05'}'
                                      : widget.pageType == 'Debit Note'
                                          ? 'Delivery Note Number : ${widget.typeNumber ?? '05'}'
                                          : widget.pageType == 'Purchase List'
                                              ? 'Purchase Order Number : ${widget.typeNumber ?? '05'}'
                                              : widget.pageType
                                                          ?.toLowerCase() ==
                                                      'sales return'
                                                  ? 'Sales Return Number : ${widget.typeNumber ?? '05'}'
                                                  : 'Invoice Name : ${widget.typeNumber ?? '05'}',
              style: TextStyles.medium(14.sp, fontColor: AppColors.grey929da9),
            ),
          ],
        ),
        actions: [
          GestureDetector(
              onTap: () async {
                receivedData = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LiveTemplateSettingScreenView(
                      receivedData: widget.typesData,
                    ),
                  ),
                );
                log('Received file: ${receivedData?['file']}');
                log('Received file: ${receivedData?['id']}');
                log('Recivice Url :- ${receivedData?['url']}');

                receivedFile = receivedData?['file'];
                receivedTemplateId = receivedData?['id'];
                url = receivedData?['url'];

                log('####### ------- $url');

                setState(() {});
              },
              child: SvgPicture.asset(
                Assets.icons.settings.path,
              )),
          IconButton(
            onPressed: () {
              Get.bottomSheet(
                OptionBottomsheetView(
                  pageType: widget.pageType,
                  status: widget.status,
                  typesData: widget.typesData,
                ),
                isScrollControlled: true,
              );
            },
            icon: Assets.icons.menu.svg(),
          )
        ],
      ),
      backgroundColor: AppColors.webBg,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Expanded(
              //   child: Align(
              //       alignment: Alignment.topCenter,
              //       child: (widget.templateUrl != null &&
              //               widget.templateUrl!.isNotEmpty)
              //           ? SfPdfViewer.network(
              //               widget.templateUrl!,
              //               key: pdfViewerKey,
              //             )
              //           : const Center(
              //               child: Text('No Document Found'),
              //             )),
              // ),

              receivedFile != null
                  ? Expanded(
                      child: Align(
                          alignment: Alignment.topCenter,
                          child: SfPdfViewer.file(
                            receivedFile!,
                            key: pdfViewerKey,
                          )),
                    )
                  : widget.docFile != null
                      ? Expanded(
                          child: Align(
                              alignment: Alignment.topCenter,
                              child: SfPdfViewer.file(
                                widget.docFile!,
                                key: pdfViewerKey,
                              )),
                        )
                      : widget.invoiceUrl != null && widget.invoiceUrl != ''
                          ? Expanded(
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SfPdfViewer.network(
                                  widget.invoiceUrl!,
                                  key: pdfViewerKey,
                                ),
                              ),
                            )
                          : Expanded(
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: SfPdfViewer.network(
                                  widget.templateUrl!,
                                  key: pdfViewerKey,
                                ),
                              ),
                            ),

              /*     Gap(30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Activity',
                    style: TextStyles.bold(16.sp),
                  ),
                ),
              ),*/
              Gap(20.h),
              Container(
                padding: EdgeInsets.only(
                    left: 20.w, right: 20.w, top: 10.h, bottom: 20.h),
                width: Get.width,
                color: AppColors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            flex: 2,
                            child: Text(
                              widget.clientName ?? 'Name',
                              maxLines: 2,
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors().dynamicThemeColor),
                            )),
                        Gap(15.w),
                        Expanded(
                            child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            (widget.pageType == 'Delivery')
                                ? '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(widget.totalAmount?.toString() ?? '0'))}'
                                : '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(widget.totalAmount?.toString() ?? '0'))}',
                            /*(widget.pageType == 'Delivery')
                                ? '${appController.currencySymbolOnly} : ${double.parse(widget.totalAmount?.toString() ?? '0').toStringAsFixed(2)}'
                                : '${appController.currencySymbolOnly} : ${double.parse(widget.totalAmount?.toString() ?? '0').toStringAsFixed(2)}',*/
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors().dynamicThemeColor),
                          ),
                        ))
                      ],
                    ),
                    Gap(10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            (widget.pageType == 'Payment Out')
                                ? DateFormat.yMMMd().format(widget.dueDate!)
                                : ((widget.dueDate ?? DateTime.now())
                                        .difference(DateTime.now())
                                        .inDays
                                        .isNegative)
                                    ? '${DateFormat.yMMMd().format(widget.dueDate ?? DateTime.now())} - Due ${(widget.dueDate ?? DateTime.now()).difference(DateTime.now()).inDays.abs()} Days Ago'
                                    : '${DateFormat.yMMMd().format(widget.dueDate ?? DateTime.now())} - Due in ${(widget.dueDate ?? DateTime.now()).difference(DateTime.now()).inDays} Days',
                            style: TextStyles.semiBold(
                              16.sp,
                              fontColor: AppColors.grey929da9,
                            ),
                          ),
                        ),
                        if (widget.pageType != 'Payment Out')
                          (widget.pageType != 'Delivery')
                              ? (widget.status == 'Paid' ||
                                      widget.status == 'Checked' ||
                                      widget.status == 'Clear')
                                  ? greenLabel(
                                      label: (widget.pageType == 'Invoice')
                                          ? 'Paid'
                                          : (widget.pageType == 'Estimate')
                                              ? 'Checked'
                                              : 'Clear',
                                    )
                                  : (widget.status == 'Unpaid' ||
                                          widget.status == 'Unchecked' ||
                                          widget.status == 'Not Clear')
                                      ? yellowLabel(
                                          label: (widget.pageType == 'Invoice')
                                              ? 'Unpaid'
                                              : (widget.pageType == 'Estimate')
                                                  ? 'Unchecked'
                                                  : 'Unclear')
                                      : (widget.status?.toLowerCase() ==
                                              'overdue')
                                          ? redLabel(label: 'OverDue')
                                          : draftLabel()
                              : (widget.status?.toLowerCase() == 'delivered')
                                  ? greenLabel(label: 'Delivered')
                                  : (widget.status?.toLowerCase() ==
                                          'not delivered')
                                      ? yellowLabel(label: 'Undelivered')
                                      : draftLabel(),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  int getLength() {
    switch (widget.pageType) {
      case 'Invoice':
        return appController.businessInvoiceList.length;
      case 'Estimate':
        return appController.businessEstimateList.length;
      case 'Delivery':
        return appController.businessDeliveryList.length;
      case 'Purchase':
        return purchaseRecordPageController.purchaseData.length;
      case 'Purchase Return':
        return purchaseReturnPageController.purchaseReturnData.length;
      case 'Purchase List':
        return purchaseListPageController.purchaseListData.length;
      case 'Sales Return':
        return salesReturnPageController.salesReturnData.length;
      default:
        return 0;
    }
  }
}
