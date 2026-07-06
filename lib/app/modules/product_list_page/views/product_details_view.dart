import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../utils/app_image_viewer.dart';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../controllers/product_list_page_controller.dart';

class ProductDetailsView extends StatefulWidget {
  Product product;
  String page;

  ProductDetailsView({super.key, required this.product, required this.page});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  ProductListPageController productListPageController =
      Get.put(ProductListPageController());
  ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);

  onPressedDeleteProduct() async {
    Get.bottomSheet(
      CommonDeleteWarningBottomSheet(
        onCancel: () {
          Get.back();
        },
        onClose: () {
          Get.back();
        },
        onDelete: () async {
          Get.back();
          await productListPageController.deleteProduct(
            pl,
            productID: widget.product.id!,
          );
          if (widget.page == 'Invoice') {
            CreateInvoicePageController invoice = Get.find();
            invoice.selectedProducts
                .removeWhere((e) => e.id == widget.product.id);
            invoice.calculationProductSubTotal();
            invoice.update();
          } else if (widget.page == 'Estimate') {
            CreateEstimatePageController estimate = Get.find();
            estimate.selectedProducts
                .removeWhere((e) => e.id == widget.product.id);
            estimate.calculationProductSubTotal();
            estimate.update();
          } else if (widget.page == 'Delivery') {
            CreateDeliveryNotePageController delivery = Get.find();
            delivery.selectedProducts
                .removeWhere((e) => e.id == widget.product.id);
            delivery.calculationProductSubTotal();
            delivery.update();
          } else if (widget.page == 'Purchase') {
            CreatePurchaseRecordPageController purchase = Get.find();
            purchase.selectedProducts
                .removeWhere((e) => e.id == widget.product.id);
            purchase.calculationProductSubTotal();
            purchase.update();
          } else if (widget.page == 'Purchase List') {
            CreatePurchaseListPageController purchaseList = Get.find();
            purchaseList.selectedProducts
                .removeWhere((e) => e.id == widget.product.id);
            purchaseList.calculationProductSubTotal();
            purchaseList.update();
          }
          Get.back();
        },
      ),
    );
  }

  onPressedEditProduct() {
    Get.toNamed(Routes.PRODUCT_CREATE_PAGE,
        arguments: [widget.product, widget.page]);
  }

  double totalTax = 0.0;

  getTotalTax() {
    if (widget.product.taxes != null) {
      for (ProductTax element in widget.product.taxes!) {
        totalTax += element.value!;
      }
    }
  }

  @override
  void initState() {
    getTotalTax();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            widget.product.title ?? '',
            style: TextStyles.bold(20.sp, fontColor: AppColors.blueShade2nd),
          ),
          // actions: [
          //   GestureDetector(
          //     onTap: onPressedEditProduct,
          //     child: Container(
          //       height: 30,
          //       width: 30,
          //       decoration: BoxDecoration(
          //           color: AppColors.lightGreen, shape: BoxShape.circle),
          //       alignment: Alignment.center,
          //       child: Assets.icons.editPenWhite.svg(color: AppColors().dynamicThemeColor),
          //     ),
          //   ),
          //   Gap(5.w),
          //   Padding(
          //     padding: EdgeInsets.only(right: 20.sp),
          //     child: InkWell(
          //       onTap: () {
          //         onPressedDeleteProduct();
          //       },
          //       child: Container(
          //         height: 30,
          //         width: 30,
          //         decoration: BoxDecoration(
          //             color: AppColors.lightGreen, shape: BoxShape.circle),
          //         alignment: Alignment.center,
          //         child: Assets.icons.delete.svg(color: AppColors().dynamicThemeColor),
          //       ),
          //     ),
          //   ),
          // ],
        ),
        bottomNavigationBar: Row(
          children: [
            Expanded(
                child: InkWell(
              onTap: () {
                onPressedDeleteProduct();
              },
              child: Container(
                  height: 60,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  color: AppColors.blueShade2nd,
                  alignment: AlignmentDirectional.center,
                  child: Text(
                    'Delete',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  )),
            )),
            Expanded(
                child: InkWell(
              onTap: onPressedEditProduct,
              child: Container(
                height: 60,
                color: AppColors().dynamicThemeColor,
                child: Center(
                  child: Text(
                    'Edit',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                ),
              ),
            )),
          ],
        ),
        body: ListView(
          children: [
            Gap(20.h),
            SizedBox(
              height: 300.h,
              width: Get.width,
              child: AppImageViewer.showNetworkImage(
                  url: widget.product.thumbnail, boxFit: BoxFit.cover),
            ),
            Gap(20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title ?? '',
                    style: TextStyles.bold(20.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(5.sp),
                  RichText(
                    text: TextSpan(
                      text: 'Selling Price : ',
                      children: [
                        TextSpan(
                          text:
                              ' ${appController.currencySymbolOnly} ${moneyFormatter(widget.product.sellingPrice ?? 0)}',
                          // ' ${appController.currencySymbolOnly} ${widget.product.sellingPrice?.toStringAsFixed(2) ?? 0}',
                          style: TextStyles.semiBold(18.sp),
                        ),
                      ],
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(30.sp),
                  Text(
                    'Product Details',
                    style: TextStyles.bold(18.sp, fontColor: AppColors.c545454),
                  ),
                  Gap(10.h),
                  GridView.builder(
                    itemCount: widget.product.attributes == null
                        ? 0
                        : widget.product.attributes!.length,
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 50.w,
                      childAspectRatio: 2 / 1,
                      // childAspectRatio: 1,
                    ),
                    itemBuilder: (context, i) {
                      var attribute = widget.product.attributes![i];
                      return SizedBox(
                        // height: 100,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${attribute.label}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.semiBold(
                                16.sp,
                                fontColor: AppColors.grey929da9,
                              ),
                            ),
                            Expanded(child: Gap(5.h)),
                            Text(
                              '${attribute.value}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.semiBold(14.sp),
                            ),
                            Expanded(child: Gap(15.sp)),
                            RotatedBox(
                              quarterTurns: 2,
                              child: Assets.icons.slideBar.svg(),
                            ),
                            Expanded(child: Gap(15.sp)),
                          ],
                        ),
                      );
                    },
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.product.sku != null)
                            Text(
                              'SKU',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                          if (widget.product.sku != null) Gap(5.h),
                          if (widget.product.sku != null)
                            Text(
                              widget.product.sku ?? 'SKU',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          if (widget.product.sku != null) Gap(15.sp),
                          if (widget.product.sku != null)
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),
                          if (widget.product.sku != null) Gap(15.sp),
                          Text(
                            'Base price',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(5.h),
                          Text(
                            moneyFormatter(widget.product.basePrice ?? 0),
                            // '${widget.product.basePrice ?? 0}',
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(15.sp),
                          RotatedBox(
                              quarterTurns: 2,
                              child: Assets.icons.slideBar.svg()),
                          Gap(15.sp),
                          Text(
                            'Discount',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(5.h),
                          Text(
                            (widget.product.discount?.type == 'fixed')
                                ? '${appController.currencySymbolOnly} ${moneyFormatter(widget.product.discount?.discountAmount ?? 0)}'
                                : '${widget.product.discount?.value ?? 0} %',
                            /*(widget.product.discount?.type == 'fixed')
                                ? '${appController.currencySymbolOnly} ${widget.product.discount?.discountAmount ?? 0}'
                                : '${widget.product.discount?.value ?? 0} %',*/
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(15.sp),
                          RotatedBox(
                              quarterTurns: 2,
                              child: Assets.icons.slideBar.svg()),
                          Gap(15.sp),
                          Text(
                            'Tax',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(5.h),
                          Text(
                            '$totalTax %',
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      )),
                      Gap(50.w),
                      Expanded(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.product.hsnOrSacNumber != null)
                            Text(
                              'HSN',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.grey929da9),
                            ),
                          if (widget.product.hsnOrSacNumber != null) Gap(5.h),
                          if (widget.product.hsnOrSacNumber != null)
                            Text(
                              widget.product.hsnOrSacNumber ?? 'HSN',
                              style: TextStyles.semiBold(16.sp),
                            ),
                          if (widget.product.hsnOrSacNumber != null) Gap(15.sp),
                          if (widget.product.hsnOrSacNumber != null)
                            RotatedBox(
                                quarterTurns: 2,
                                child: Assets.icons.slideBar.svg()),
                          if (widget.product.hsnOrSacNumber != null) Gap(15.sp),
                          Text(
                            'Purchase Base Price',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(5.h),
                          Text(
                            moneyFormatter(
                                widget.product.purchaseBasePrice ?? 0),
                            // '${widget.product.purchaseBasePrice?.toStringAsFixed(2) ?? 0}',
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(15.sp),
                          RotatedBox(
                              quarterTurns: 2,
                              child: Assets.icons.slideBar.svg()),
                          Gap(15.sp),
                          Text(
                            'Purchase Price (With Tax)',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(5.h),
                          Text(
                            moneyFormatter(widget.product.purchasePrice ?? 0),
                            // '${widget.product.purchasePrice?.toStringAsFixed(2) ?? 0}',
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Gap(15.sp),
                          RotatedBox(
                              quarterTurns: 2,
                              child: Assets.icons.slideBar.svg()),
                          Gap(15.sp),
                          Text(
                            'Quantity',
                            style: TextStyles.semiBold(16.sp,
                                fontColor: AppColors.grey929da9),
                          ),
                          Gap(5.h),
                          Text(
                            '${widget.product.quantity ?? 0}',
                            style: TextStyles.semiBold(16.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ))
                    ],
                  ),
                  Gap(30.h),
                  if (widget.product.description != null)
                    Text(
                      'Description',
                      style:
                          TextStyles.bold(18.sp, fontColor: AppColors.c545454),
                    ),
                  if (widget.product.description != null) Gap(10.h),
                  if (widget.product.description != null)
                    Text(
                      widget.product.description ?? '',
                      style: TextStyles.medium(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                ],
              ),
            ),
            Gap(40.h)
          ],
        ));
  }
}
