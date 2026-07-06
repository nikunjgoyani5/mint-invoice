import '../../../../../exports.dart';
import '../../../../data/ads_service/ad_label.dart';
import '../../../../data/ads_service/ads_service.dart';
import '../../../../data/models/all_product_reaponse.dart';
import '../../../../data/models/batch_model.dart';
import '../../../../data/repositories/batch_and_expiry_repository.dart';
import '../../../../theme/common_widget/common_snack_bar.dart';
import '../../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../../product_create_page/controllers/product_create_page_controller.dart';
import '../../controllers/product_list_page_controller.dart';

class CreateBatchView extends StatefulWidget {
  final Product? product;
  final bool? isUpdate;
  final BatchData? batch;
  final int? val;
  final bool? fromSelection;
  final String page;

  var streamController;

  CreateBatchView(
      {super.key,
      required this.isUpdate,
      required this.product,
      this.batch,
      this.val,
      this.fromSelection = false,
      required this.page,
      this.streamController});

  @override
  State<CreateBatchView> createState() => _CreateBatchViewState();
}

class _CreateBatchViewState extends State<CreateBatchView> {
  late ProductListPageController controller;
  late CreatePurchaseRecordPageController purchaseRecordController;
  late CreateInvoicePageController invoiceController;
  late CreateEstimatePageController estimateController;
  late CreateDeliveryNotePageController deliveryNoteController;
  late CreatePurchaseListPageController purchaseListController;
  late ProductCreatePageController productCreatePageController;

  // TextEditingController batchNameController = TextEditingController();
  TextEditingController batchQtyController = TextEditingController();
  TextEditingController expiryDateController = TextEditingController();
  DateTime? expiryDate;
  FocusNode batchNameFocusNode = FocusNode();

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickExpiryDate() async {
    DateTime? pickedDate = expiryDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: expiryDate ?? DateTime.now());
    if (pickedDate != null) {
      expiryDate = pickedDate;
      expiryDateController.text = DateFormat('yMMMMd').format(expiryDate!);
    }
    setState(() {});
  }

  Future createBatch(ProgressLoader pl) async {
    await pl.show();
    try {
      Response? res = await BatchAndExpiryRepository.createBatch(
        data: {
          'business': StorageService.getBusinessId(),
          'product': widget.product!.id!,
          // 'name': batchNameController.text,
          if (expiryDate != null) 'expireDate': expiryDate,
          'quantity': batchQtyController.text,
        },
      );
      if (widget.page == 'Product') {
        await controller.getAllProductWiseBatch(
            widget.product!, widget.streamController);
        controller.setProduct();
      } else if (widget.page == 'Product Create') {
        await controller.getAllProductWiseBatch(
            widget.product!, widget.streamController);
        controller.setProduct();
        productCreatePageController.productQtyController.text =
            (int.parse(productCreatePageController.productQtyController.text) +
                    int.parse(batchQtyController.text))
                .toString();
      } else if (widget.page == 'Purchase') {
        await purchaseRecordController.setProduct();
      } else if (widget.page == 'Invoice') {
        await invoiceController.setProduct();
      } else if (widget.page == 'Estimate') {
        await estimateController.setProduct();
      } else if (widget.page == 'Delivery') {
        await deliveryNoteController.setProduct();
      } else if (widget.page == 'Purchase List') {
        await purchaseListController.setProduct();
      }
      await pl.hide();
      appController.update();
      Get.back();
      appController.showToast('Batch created successfully');
      // showSnackBar(title: 'Batch', message: 'Batch created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE BATCH == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Batch',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE BATCH == ERROR == $e');
    }
  }

  Future updateBatch(ProgressLoader pl) async {
    await pl.show();
    try {
      await BatchAndExpiryRepository.updateBatch(
        batchID: widget.batch!.id!,
        data: {
          'business': StorageService.getBusinessId(),
          'product': widget.product!.id!,
          // 'name': batchNameController.text,
          if (expiryDate != null) 'expireDate': expiryDate,
          'quantity': batchQtyController.text,
        },
      );
      await controller.getAllProductWiseBatch(
          widget.product!, widget.streamController);
      await appController.getAllProductsOfCurrentBusiness('');
      appController.update();
      await pl.hide();
      Get.back();
      showSnackBar(
          title: 'Batch',
          message: 'Batch updated successfully',
          bgColor: AppColors().dynamicThemeColor);
    } on DioException catch (e) {
      pl.hide();
      log('CREATE Batch :: DIO EXCEPTION => $e');
    } catch (e) {
      pl.hide();
      log('CREATE Batch :: ERROR => $e');
    }
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Quantity' &&
        BigInt.parse(val.toString()) == BigInt.zero) {
      return 'Quantity can not be 0';
    }
    return null;
  }

  initController() {
    if (widget.page == 'Product') {
      controller = Get.find<ProductListPageController>();
    } else if (widget.page == 'Product Create') {
      controller = Get.find<ProductListPageController>();
      productCreatePageController = Get.find<ProductCreatePageController>();
    } else if (widget.page == 'Purchase') {
      purchaseRecordController = Get.find<CreatePurchaseRecordPageController>();
    } else if (widget.page == 'Invoice') {
      invoiceController = Get.find<CreateInvoicePageController>();
    } else if (widget.page == 'Estimate') {
      estimateController = Get.find<CreateEstimatePageController>();
    } else if (widget.page == 'Delivery') {
      deliveryNoteController = Get.find<CreateDeliveryNotePageController>();
    } else if (widget.page == 'Purchase List') {
      purchaseListController = Get.find<CreatePurchaseListPageController>();
    }
  }

  @override
  void initState() {
    batchNameFocusNode.requestFocus();
    initController();
    if (widget.isUpdate != null && widget.isUpdate == true) {
      batchQtyController.text = '${widget.batch?.quantity}';
      expiryDate = widget.batch?.expireDate /*?? DateTime.now()*/;
      if (expiryDate != null) {
        expiryDateController.text = DateFormat('yMMMMd').format(expiryDate!);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Scaffold(
        appBar: AppBar(
          shape: const Border(
              bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () async {
              await adService.showInterAds(() async {
                Get.back();
              }, AdsLabel.batchIntrestitial);
            },
          ),
          title: Text(
            (widget.isUpdate ?? false) ? 'Update Batch' : 'Create Batch',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: const [
            /* Padding(
              padding: EdgeInsets.only(right: 20.w, left: 5.w),
              child: Lottie.asset(AppAnimationJsonString.guidPlayButtonGreen,
                  height: 50.h, width: 50.w),
            )*/
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: CommonButton(
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.isUpdate == false ? 'Save' : 'Update',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
                Gap(20.h),
                Assets.icons.nextArrow.svg()
              ],
            ),
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                if (widget.isUpdate == false) {
                  await adService.showInterAds(() async {
                    await createBatch(pl);
                  }, AdsLabel.batchIntrestitial);
                } else {
                  await adService.showInterAds(() async {
                    await updateBatch(pl);
                  }, AdsLabel.batchIntrestitial);
                }
              }
            },
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gap(20.h),
                // Text(
                //   'Batch Name',
                //   style: TextStyles.semiBold(16.sp),
                // ),
                // Gap(12.sp),
                // CommonTextField(
                //   controller: batchNameController,
                //   hintText: 'Enter Batch Name',
                //   onChanged: (p0) {
                //     setState(() {});
                //   },
                // ),
                Gap(20.h),
                Text(
                  'Batch Quantity',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.sp),
                CommonTextField(
                  focusNode: batchNameFocusNode,
                  controller: batchQtyController,
                  hintText: 'Number of item',
                  onChanged: (p0) {
                    setState(() {});
                  },
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true, signed: true),
                  inputFormatters: <TextInputFormatter>[
                    appController.digitWithoutPoint
                  ],
                  validator: (val) => validator(val, 'Quantity'),
                  errorBorderSide: const BorderSide(color: AppColors.red),
                  focusedErrorBorderSide:
                      const BorderSide(color: AppColors.red),
                ),
                Gap(20.sp),
                Text(
                  'Expiry Date',
                  style: TextStyles.semiBold(16.sp),
                ),
                Gap(12.sp),
                CommonTextField(
                  controller: expiryDateController,
                  hintText: 'Select Date',
                  readOnly: true,
                  onTap: /*widget.isUpdate == false ?*/
                      pickExpiryDate /*: null*/,
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColors.grey929da9,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
