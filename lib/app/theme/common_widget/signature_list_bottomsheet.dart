import 'package:flutter/cupertino.dart';

import '../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';

import '../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../modules/settings_page/controllers/settings_page_controller.dart';
import 'common_delete_warning_bottomsheet.dart';

import '../../data/models/signature_model.dart';
import '../../data/repositories/signature_repository.dart';

import '../../../exports.dart';

class SignatureListBottomsheet extends StatefulWidget {
  final String page;

  const SignatureListBottomsheet({super.key, required this.page});

  @override
  State<SignatureListBottomsheet> createState() =>
      _SignatureListBottomsheetState();
}

class _SignatureListBottomsheetState extends State<SignatureListBottomsheet> {
  String selectedSignature = '';

  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late SettingsPageController settingsPageController;

  initController() {
    if (widget.page == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      createEstimatePageController = Get.find<CreateEstimatePageController>();
    } else {
      settingsPageController = Get.find<SettingsPageController>();
    }
  }

  StreamController<SignatureModel> streamController =
      StreamController<SignatureModel>();

  Stream<SignatureModel> get signatureDataStream => streamController.stream;

  getAllSignatures() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      SignatureModel res = await SignatureRepository.getAllSignature(
        id: StorageService.getBusinessId(),
      );
      streamController.sink.add(res);
    } on DioException catch (e) {
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL CLIENTS :: ERROR => $e');
    }
  }

  deleteSignature(ProgressLoader pl, {String? signatureId}) async {
    log('DELETE INVOICE ID - $signatureId');
    try {
      await pl.show();
      await SignatureRepository.deleteSignature(
        id: signatureId ?? '',
      );
      await getAllSignatures();
      setState(() {});
      await pl.hide();
      appController.showToast('Signature deleted successfully');
    } catch (e) {
      log('Delete Signature Error :- $e');
    }
  }

  @override
  void initState() {
    initController();
    super.initState();
  }

  @override
  void dispose() {
    streamController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return Container(
      constraints: BoxConstraints(maxHeight: Get.height),
      child: SingleChildScrollView(
        child: CommonBottomSheet(
          height: 550.h,
          child: StreamBuilder<SignatureModel>(
              stream: signatureDataStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text('Error fetching signatures');
                } else if (snapshot.hasData) {
                  List<SignatureData> res = snapshot.data?.data ?? [];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Add Signature',
                        style:
                            TextStyles.bold(26.sp, fontColor: AppColors.black),
                      ).paddingOnly(left: 15),
                      (res.isNotEmpty)
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Gap(10.h),
                                CupertinoButton(
                                  onPressed: () {
                                    Get.back();
                                    Get.toNamed(
                                      Routes.SIGNATURE_PAGE,
                                      arguments: widget.page,
                                    );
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
                                        'Draw Signature',
                                        style: TextStyles.medium(
                                          20.sp,
                                          fontColor: AppColors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(16.h),
                                SizedBox(
                                  height: 345.h,
                                  child: ListView.separated(
                                    separatorBuilder: (context, index) =>
                                        Gap(10.h),
                                    shrinkWrap: true,
                                    padding: EdgeInsets.only(left: 20.w),
                                    itemCount: res.length,
                                    itemBuilder: (context, i) {
                                      return (widget.page == 'Setting')
                                          ? Container(
                                              alignment: Alignment.center,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 10.h),
                                              height: 65.h,
                                              decoration: BoxDecoration(
                                                  color:
                                                      AppColors.radioTileColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r)),
                                              child: Row(
                                                children: [
                                                  Gap(20.w),
                                                  Expanded(
                                                    child: Text(
                                                      res[i].name ?? '',
                                                      style:
                                                          TextStyles.semiBold(
                                                              16.sp),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  SizedBox(
                                                    width: 100,
                                                    child: Image.network(
                                                      res[i].signatureImage ??
                                                          '',
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  Gap(20.w),
                                                ],
                                              ),
                                            )
                                          : InkWell(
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
                                                      await deleteSignature(pl,
                                                          signatureId:
                                                              res[i].id);
                                                      Get.back();
                                                    },
                                                  ),
                                                  isScrollControlled: true,
                                                );
                                              },
                                              onTap: () {
                                                if (widget.page == 'Invoice') {
                                                  createInvoicePageController
                                                          .selectedSignature =
                                                      res[i].id ?? '';
                                                  createInvoicePageController
                                                          .signatureImportPath =
                                                      res[i].signatureImage;
                                                  createInvoicePageController
                                                      .update();
                                                } else {
                                                  createEstimatePageController
                                                          .selectedSignature =
                                                      res[i].id ?? '';
                                                  createEstimatePageController
                                                          .signatureImportPath =
                                                      res[i].signatureImage;
                                                  createEstimatePageController
                                                      .update();
                                                }
                                                setState(() {});
                                                Get.back();
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 10.h),
                                                height: 65.h,
                                                decoration: BoxDecoration(
                                                    color: AppColors
                                                        .radioTileColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.r)),
                                                child: Row(
                                                  children: [
                                                    Radio(
                                                      activeColor:
                                                          AppColors.green,
                                                      value: res[i].id,
                                                      groupValue: (widget
                                                                  .page ==
                                                              'Invoice')
                                                          ? createInvoicePageController
                                                              .selectedSignature
                                                          : createEstimatePageController
                                                              .selectedSignature,
                                                      onChanged: (value) {
                                                        if (widget.page ==
                                                            'Invoice') {
                                                          createInvoicePageController
                                                                  .selectedSignature =
                                                              value ?? '';
                                                          createInvoicePageController
                                                              .signatureImportPath = res[
                                                                  i]
                                                              .signatureImage;
                                                          createInvoicePageController
                                                              .update();
                                                        } else {
                                                          createEstimatePageController
                                                                  .selectedSignature =
                                                              value ?? '';
                                                          createEstimatePageController
                                                              .signatureImportPath = res[
                                                                  i]
                                                              .signatureImage;
                                                          createEstimatePageController
                                                              .update();
                                                        }
                                                        setState(() {});
                                                        Get.back();
                                                      },
                                                    ),
                                                    // Gap(20.w),
                                                    Expanded(
                                                      child: Text(
                                                        res[i].name ?? '',
                                                        style:
                                                            TextStyles.semiBold(
                                                                16.sp),
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    SizedBox(
                                                      width: 100,
                                                      child: Image.network(
                                                        res[i].signatureImage ??
                                                            '',
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    Gap(20.w),
                                                  ],
                                                ),
                                              ),
                                            );
                                    },
                                  ),
                                ),
                              ],
                            )
                          : Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Gap(120.h),
                                  InkWell(
                                      onTap: () async {
                                        await Get.toNamed(Routes.SIGNATURE_PAGE,
                                            arguments: widget.page);
                                        await getAllSignatures();
                                      },
                                      child:
                                          Assets.images.drawSignatureBtn.svg()),
                                  Gap(25.h),
                                  Text(
                                    'No Signature Found',
                                    style: TextStyles.bold(20.sp),
                                  ),
                                  Gap(10.h),
                                  Text(
                                    '"Create your signature in \'Draw Signature,\' and it will appear here, so no need to re-add it."',
                                    style: TextStyles.medium(14.sp,
                                        fontColor: AppColors.grey929da9),
                                    textAlign: TextAlign.center,
                                  ),
                                  Gap(150.h),
                                ],
                              ),
                            )
                    ],
                  );
                } else {
                  getAllSignatures();
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
              }),
        ),
      ),
    );
  }
}
