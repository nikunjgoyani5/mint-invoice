import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../controllers/service_list_page_controller.dart';

class ServiceQuantitySheet extends StatefulWidget {
  final int index;
  final ServiceData? service;
  final String page;

  const ServiceQuantitySheet({
    super.key,
    required this.page,
    required this.index,
    required this.service,
  });

  @override
  State<ServiceQuantitySheet> createState() => _ProductQuantitySheetState();
}

class _ProductQuantitySheetState extends State<ServiceQuantitySheet> {
  TextEditingController controller = TextEditingController();
  late ServiceListPageController serviceController;
  late CreateInvoicePageController invoiceController;
  late CreateEstimatePageController estimateController;

  FocusNode qtyFocusNode = FocusNode();

  @override
  void initState() {
    controller.text = widget.service?.selectedQuantity?.toString() ?? '0';
    initController();
    qtyFocusNode.requestFocus();
    super.initState();
  }

  initController() {
    if (widget.page == 'Service') {
      serviceController = Get.find<ServiceListPageController>();
    } else if (widget.page == 'Invoice') {
      invoiceController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      estimateController = Get.find<CreateEstimatePageController>();
    }
  }

  saveProductQuantity(int index) {
    int quantity = int.parse(controller.text);
    if (widget.page == 'Service') {
      serviceController.saveServiceQuantity(index, quantity);
    } else if (widget.page == 'Invoice') {
      invoiceController.saveServiceQuantity(index, quantity);
    } else if (widget.page == 'Estimate') {
      estimateController.saveServiceQuantity(index, quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quantity',
              style: TextStyles.bold(
                26.sp,
                fontColor: AppColors.black,
              ),
            ),
            Gap(20.h),
            CommonTextField(
              hintText: 'Enter Quantity',
              controller: controller,
              focusNode: qtyFocusNode,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
            ),
            Gap(20.h),
            CommonButton(
              onPressed: () {
                Get.back();
                if (controller.text.isNotEmpty) {
                  saveProductQuantity(widget.index);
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
