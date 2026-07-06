import '../../../exports.dart';
import '../../modules/client_report_page/controllers/client_report_page_controller.dart';
import '../../modules/gst_report_page/controllers/gst_report_page_controller.dart';
import '../../modules/inventory_report_screen/controllers/inventory_report_screen_controller.dart';
import '../../modules/items_report_page/controllers/items_report_page_controller.dart';
import '../../modules/loss_report_page/controllers/loss_report_page_controller.dart';
import '../../modules/payment_report_page/controllers/payment_report_page_controller.dart';
import '../../modules/sales_report_page/controllers/sales_report_page_controller.dart';
import '../../utils/file_store_local_storage_utils.dart';

class CommonExportReportBottomsheet extends StatefulWidget {
  final String type;
  final String? reportId;
  const CommonExportReportBottomsheet(
      {super.key, required this.type, this.reportId});

  @override
  State<CommonExportReportBottomsheet> createState() =>
      _CommonExportReportBottomsheetState();
}

class _CommonExportReportBottomsheetState
    extends State<CommonExportReportBottomsheet> {
  late SalesReportPageController salesReportPageController;
  late PaymentReportPageController paymnetReportPageController;
  late ClientReportPageController clientReportPageController;
  late ItemsReportPageController itemsReportPageController;
  late LossReportPageController lossReportPageController;
  late GstReportPageController gstReportPageController;
  late InventoryReportScreenController inventoryReportScreenController;

  initController() {
    if (widget.type == 'Sales Report') {
      salesReportPageController = Get.find();
    } else if (widget.type == 'Payment Report') {
      paymnetReportPageController = Get.find();
    } else if (widget.type == 'Client Report') {
      clientReportPageController = Get.find();
    } else if (widget.type == 'Item Report') {
      itemsReportPageController = Get.find();
    } else if (widget.type == 'Loss Report') {
      lossReportPageController = Get.find();
    } else if (widget.type == 'Gst Report') {
      gstReportPageController = Get.find();
    } else if (widget.type == 'Inventory Report') {
      inventoryReportScreenController = Get.find();
    }
  }

  @override
  void initState() {
    initController();
    super.initState();
  }

  String selectedValue = 'csv';
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Export ${widget.type}',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Gap(10.sp),
            ListTile(
              onTap: () {
                setState(() {
                  selectedValue = 'csv';
                });
              },
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 30.r,
                backgroundColor: AppColors.green,
                child: Assets.icons.pdf.svg(),
              ),
              title: Text(
                'CSV',
                style: TextStyles.bold(20.sp),
              ),
              trailing: Radio(
                  fillColor: const WidgetStatePropertyAll(AppColors.green),
                  focusColor: AppColors.grey929da9,
                  value: 'csv',
                  groupValue: selectedValue,
                  onChanged: (val) {
                    setState(() {
                      selectedValue = val!;
                    });
                  }),
            ),
            Gap(10.sp),
            ListTile(
              onTap: () {
                setState(() {
                  selectedValue = 'pdf';
                });
              },
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 30.r,
                backgroundColor: AppColors.green,
                child: Assets.icons.pdf.svg(),
              ),
              title: Text(
                'PDF',
                style: TextStyles.bold(20.sp),
              ),
              trailing: Radio(
                  fillColor: const WidgetStatePropertyAll(AppColors.green),
                  focusColor: AppColors.grey929da9,
                  value: 'pdf',
                  groupValue: selectedValue,
                  onChanged: (val) {
                    setState(() {
                      selectedValue = val!;
                    });
                  }),
            ),
            Gap(35.sp),
            CommonButton(
              widget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Export ${selectedValue.toUpperCase()} Format',
                    style: TextStyles.bold(
                      18,
                      fontColor: AppColors.white,
                    ),
                  ),
                  const Gap(10),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
              onPressed: () async {
                if (widget.type == 'Sales Report') {
                  if (widget.reportId == null) {
                    await salesReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await salesReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Payment Report') {
                  if (widget.reportId == null) {
                    await paymnetReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await paymnetReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Client Report') {
                  if (widget.reportId == null) {
                    await clientReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await clientReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Item Report') {
                  if (widget.reportId == null) {
                    await itemsReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await itemsReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Loss Report') {
                  if (widget.reportId == null) {
                    await lossReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await lossReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Gst Report') {
                  if (widget.reportId == null) {
                    await gstReportPageController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await gstReportPageController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                } else if (widget.type == 'Inventory Report') {
                  if (widget.reportId == null) {
                    await inventoryReportScreenController.createReport(
                        context, pl, selectedValue);
                  } else {
                    await inventoryReportScreenController.updateReport(
                        context, pl, selectedValue, widget.reportId!);
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CommonTypeReportBottomsheet extends StatefulWidget {
  final String type;
  final String btn;
  var report;
  CommonTypeReportBottomsheet(
      {super.key, required this.type, required this.report, required this.btn});

  @override
  State<CommonTypeReportBottomsheet> createState() =>
      _CommonTypeReportBottomsheetState();
}

class _CommonTypeReportBottomsheetState
    extends State<CommonTypeReportBottomsheet> {
  late SalesReportPageController salesReportPageController;
  late PaymentReportPageController paymnetReportPageController;
  late ClientReportPageController clientReportPageController;
  late ItemsReportPageController itemsReportPageController;
  late LossReportPageController lossReportPageController;
  late GstReportPageController gstReportPageController;

  initController() {
    if (widget.type == 'Sales Report') {
      salesReportPageController = Get.find();
    } else if (widget.type == 'Payment Report') {
      paymnetReportPageController = Get.find();
    } else if (widget.type == 'Client Report') {
      clientReportPageController = Get.find();
    } else if (widget.type == 'Item Report') {
      itemsReportPageController = Get.find();
    } else if (widget.type == 'Loss Report') {
      lossReportPageController = Get.find();
    } else if (widget.type == 'Gst Report') {
      gstReportPageController = Get.find();
    }
  }

  @override
  void initState() {
    initController();
    super.initState();
  }

  String selectedValue = 'csv';
  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return CommonBottomSheet(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.btn,
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Gap(10.sp),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 30.r,
                backgroundColor: AppColors.green,
                child: Assets.icons.pdf.svg(),
              ),
              title: Text(
                'CSV',
                style: TextStyles.bold(20.sp),
              ),
              trailing: Radio(
                  fillColor: const WidgetStatePropertyAll(AppColors.green),
                  focusColor: AppColors.grey929da9,
                  value: 'csv',
                  groupValue: selectedValue,
                  onChanged: (val) {
                    setState(() {
                      selectedValue = val!;
                    });
                  }),
            ),
            Gap(10.sp),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                radius: 30.r,
                backgroundColor: AppColors.green,
                child: Assets.icons.pdf.svg(),
              ),
              title: Text(
                'PDF',
                style: TextStyles.bold(20.sp),
              ),
              trailing: Radio(
                  fillColor: const WidgetStatePropertyAll(AppColors.green),
                  focusColor: AppColors.grey929da9,
                  value: 'pdf',
                  groupValue: selectedValue,
                  onChanged: (val) {
                    setState(() {
                      selectedValue = val!;
                    });
                  }),
            ),
            Gap(35.sp),
            CommonButton(
              widget: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.btn,
                    style: TextStyles.bold(
                      18,
                      fontColor: AppColors.white,
                    ),
                  ),
                  const Gap(10),
                  Assets.icons.nextArrow.svg(),
                ],
              ),
              onPressed: () async {
                Get.back();
                if (widget.type == 'Sales Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                } else if (widget.type == 'Payment Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                } else if (widget.type == 'Client Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                } else if (widget.type == 'Item Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                } else if (widget.type == 'Loss Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                } else if (widget.type == 'Gst Report') {
                  if (widget.btn == 'Share') {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.csvFileUrl, pl, widget.btn);
                    } else {
                      await FileStoreLocalStorageUtils.shareReport(
                          context, widget.report.pdfFileUrl, pl, widget.btn);
                    }
                  } else {
                    if (selectedValue == 'csv') {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.csvFileUrl, pl);
                    } else {
                      await FileStoreLocalStorageUtils.openDownloadedFile(
                          context, widget.report.pdfFileUrl, pl);
                    }
                  }
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
