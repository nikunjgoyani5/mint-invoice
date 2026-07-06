import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import '../controllers/product_list_page_controller.dart';

class ProductQuantitySheet extends StatefulWidget {
  final int index;
  final Product? product;
  final String page;
  final Function(TextEditingController)? onDone;

  const ProductQuantitySheet({
    super.key,
    required this.page,
    required this.index,
    required this.product,
    this.onDone,
  });

  @override
  State<ProductQuantitySheet> createState() => _ProductQuantitySheetState();
}

class _ProductQuantitySheetState extends State<ProductQuantitySheet> {
  TextEditingController controller = TextEditingController();
  late ProductListPageController productController;
  late CreateInvoicePageController invoiceController;
  late CreateEstimatePageController estimateController;
  late CreateDeliveryNotePageController deliveryNoteController;
  late CreatePurchaseRecordPageController purchaseController;
  late QuickReportController quickReportController;
  late CreatePurchaseListPageController purchaseListController;
  FocusNode qtyFocusNode = FocusNode();

  @override
  void initState() {
    controller.text = widget.product?.selectedQuantity?.toString() ?? '0';
    qtyFocusNode.requestFocus();
    initController();
    super.initState();
  }

  initController() {
    log('TOTAL QUANTITY == ${widget.product?.quantity?.toInt()}');
    if (widget.page == 'Product') {
      productController = Get.find<ProductListPageController>();
    } else if (widget.page == 'Invoice') {
      invoiceController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      estimateController = Get.find<CreateEstimatePageController>();
    } else if (widget.page == 'Delivery') {
      deliveryNoteController = Get.find<CreateDeliveryNotePageController>();
    } else if (widget.page == 'Purchase') {
      purchaseController = Get.find<CreatePurchaseRecordPageController>();
    } else if (widget.page == 'Quick Report') {
      quickReportController = Get.find<QuickReportController>();
    } else if (widget.page == 'Purchase List') {
      purchaseListController = Get.find<CreatePurchaseListPageController>();
    }
  }

  saveProductQuantity(int index) async {
    int quantity = int.parse(controller.text);
    if (widget.page == 'Product') {
      if (quantity > (widget.product?.quantity?.toInt() ?? 0)) {
        if (productController.data == 'Purchase' ||
            productController.data == 'Purchase List') {
          productController.saveProductQuantity(index, quantity);
        } else {
          productController.openBatchBottomSheet(widget.product!, quantity);
        }
      } else {
        productController.saveProductQuantity(index, quantity);
      }
    } else if (widget.page == 'Invoice') {
      if (quantity > (widget.product?.quantity?.toInt() ?? 0)) {
        invoiceController.openBatchBottomSheet(widget.product!, quantity);
      } else {
        invoiceController.saveProductQuantity(index, quantity);
      }
    } else if (widget.page == 'Estimate') {
      if (quantity > (widget.product?.quantity?.toInt() ?? 0)) {
        estimateController.openBatchBottomSheet(widget.product!, quantity);
      } else {
        estimateController.saveProductQuantity(index, quantity);
      }
    } else if (widget.page == 'Delivery') {
      if (quantity > (widget.product?.quantity?.toInt() ?? 0)) {
        deliveryNoteController.openBatchBottomSheet(widget.product!, quantity);
      } else {
        deliveryNoteController.saveProductQuantity(index, quantity);
      }
    } else if (widget.page == 'Purchase') {
      await purchaseController.saveProductQuantity(index, quantity);
    } else if (widget.page == 'Quick Report') {
      quickReportController.saveProductQuantity(
          index, quantity, widget.product!);
    } else if (widget.page == 'Purchase List') {
      purchaseListController.saveProductQuantity(index, quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Quantity',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Gap(20.h),
            CommonTextField(
              hintText: 'Enter Quantity',
              focusNode: qtyFocusNode,
              controller: controller,
              maxLength: 10,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
            ),
            Gap(20.h),
            CommonButton(
              onPressed: () {
                appController.closeKeyboard();
                Get.back();
                if (controller.text.isNotEmpty) {
                  if (widget.onDone != null) {
                    widget.onDone!(controller);
                  } else {
                    saveProductQuantity(widget.index);
                  }
                }
              },
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Done',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                  Gap(20.h),
                  Assets.icons.nextArrow.svg()
                ],
              ),
            ),
            Gap(20.h),
          ],
        ),
      ),
    );
  }
}
