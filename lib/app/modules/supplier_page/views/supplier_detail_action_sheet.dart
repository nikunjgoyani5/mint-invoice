import '../../../../main.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/purchase_record_repository.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/supplier_page_controller.dart';
import '../../../../exports.dart';

class SupplierDetailActionSheet extends GetView<SupplierPageController> {
  final Purchase purchase;

  SupplierDetailActionSheet({super.key, required this.purchase});

  @override
  final SupplierPageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: CommonBottomSheet(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Actions',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(15.h),
              GestureDetector(
                onTap: () async {
                  Get.back();
                  ProgressLoader pl =
                      ProgressLoader(Get.context!, isDismissible: false);
                  await pl.show();
                  try {
                    Response? res =
                        await PurchaseRecordRepository.updatePurchaseRecord(
                      id: purchase.id!,
                      data: {
                        'status': (purchase.status == 'Not Clear')
                            ? 'Clear'
                            : 'Not Clear',
                      },
                    );
                    await pl.hide();
                    Get.back();
                    await controller.getAllSupplier();
                  } on DioException catch (e) {
                    await pl.hide();
                    log('DIO EXCEPTION == ${e.response}');
                  } catch (e) {
                    await pl.hide();
                    log('ERROR == $e');
                  }
                },
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.unpaid.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 22,
                              width: 22),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        (purchase.status == 'Not Clear')
                            ? 'Mark Clear'
                            : 'Mark Not Clear',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.back();

                  if (appController.isUserGuest) {
                    showGuestAlertDailoge();
                  } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                      appController.withoutIAPUsingFeatureCount) {
                    FileStoreLocalStorageUtils.shareReport(
                      context,
                      purchase.templateUrl ?? '',
                      pl,
                      'Share',
                    );
                    appController.updateUserWithoutUsingIAPFeatureCount();
                  } else if (isFree) {
                    FileStoreLocalStorageUtils.shareReport(
                      context,
                      purchase.templateUrl ?? '',
                      pl,
                      'Share',
                    );
                  } else {
                    if (subActive ?? false) {
                      FileStoreLocalStorageUtils.shareReport(
                        context,
                        purchase.templateUrl ?? '',
                        pl,
                        'Share',
                      );
                    } else {
                      Get.to(() => const SendInvoiceIapScreen(
                            page: 'Send',
                          ));
                    }
                  }
                },
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.share.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 18,
                              width: 18),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Send',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.back();

                  if (appController.isUserGuest) {
                    showGuestAlertDailoge();
                  } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                      appController.withoutIAPUsingFeatureCount) {
                    FileStoreLocalStorageUtils.openDownloadedFile(
                      context,
                      purchase.templateUrl ?? '',
                      pl,
                    );
                    appController.updateUserWithoutUsingIAPFeatureCount();
                  } else if (isFree) {
                    FileStoreLocalStorageUtils.openDownloadedFile(
                      context,
                      purchase.templateUrl ?? '',
                      pl,
                    );
                  } else {
                    if (subActive ?? false) {
                      FileStoreLocalStorageUtils.openDownloadedFile(
                        context,
                        purchase.templateUrl ?? '',
                        pl,
                      );
                    } else {
                      Get.to(() => const SendInvoiceIapScreen(
                            page: 'Download',
                          ));
                    }
                  }
                },
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.download.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 20,
                              width: 20),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Download',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.back();
                  if (appController.isUserGuest) {
                    showGuestAlertDailoge();
                  } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                      appController.withoutIAPUsingFeatureCount) {
                    FileStoreLocalStorageUtils.printPdf(
                      btnType: 'Share',
                      context: context,
                      reportURL: purchase.templateUrl ?? '',
                      pl: pl,
                    );
                    appController.updateUserWithoutUsingIAPFeatureCount();
                  } else if (isFree) {
                    FileStoreLocalStorageUtils.printPdf(
                      btnType: 'Share',
                      context: context,
                      reportURL: purchase.templateUrl ?? '',
                      pl: pl,
                    );
                  } else {
                    if (subActive ?? false) {
                      FileStoreLocalStorageUtils.printPdf(
                        btnType: 'Share',
                        context: context,
                        reportURL: purchase.templateUrl ?? '',
                        pl: pl,
                      );
                    } else {
                      Get.to(() => const SendInvoiceIapScreen(
                            page: 'Print',
                          ));
                    }
                  }
                },
                child: Container(
                  height: 50,
                  width: Get.width,
                  color: AppColors.transparent,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: const BoxDecoration(
                              color: AppColors.f9f9f9, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Assets.icons.print.svg(
                              color: AppColors().dynamicThemeColor,
                              height: 20,
                              width: 20),
                        ),
                      ),
                      Gap(30.w),
                      Text(
                        'Print',
                        style: TextStyles.semiBold(20.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(15.h),
            ],
          ),
        ),
      ),
    );
  }
}
