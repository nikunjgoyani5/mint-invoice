import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../service/money_formatter.dart';
import '../../../utils/app_image_viewer.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import 'product_quantity_sheet.dart';

class QuickProductCard extends StatefulWidget {
  final Product product;
  final int index;

  const QuickProductCard(
      {super.key, required this.product, required this.index});

  @override
  State<QuickProductCard> createState() => _QuickProductCardState();
}

class _QuickProductCardState extends State<QuickProductCard> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuickReportController>(builder: (controller) {
      return Container(
        decoration: BoxDecoration(
            color: (widget.product.selectedQuantity ?? 0) == 0
                ? AppColors.white
                : AppColors().dynamicThemeColor.withOpacity(.15),
            border: (widget.product.selectedQuantity ?? 0) == 0
                ? null
                : Border.all(color: AppColors().dynamicThemeColor),
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: const [
              BoxShadow(
                color: AppColors.tileBoxShadow,
                offset: Offset(0, 3),
              )
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 100.h,
              width: Get.size.width,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  topRight: Radius.circular(10.r),
                ),
                child: AppImageViewer.showNetworkImage(
                    url: widget.product.thumbnail, boxFit: BoxFit.cover),
              ),
            ),
            Column(
              children: [
                Text(
                  widget.product.title ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyles.semiBold(16.sp),
                ).paddingSymmetric(horizontal: 5),
                Text(
                  maxLines: 2,
                  '${appController.currencySymbolOnly} ${moneyFormatter(double.parse(widget.product.sellingPrice?.toString() ?? '0'))}',
                  // '${appController.currencySymbolOnly} ${double.parse(widget.product.sellingPrice?.toString() ?? '0').toStringAsFixed(2)}',
                  style: TextStyles.medium(16.sp),
                ),
              ],
            ),
            QtyButton(
              page: 'QuickBill',
              width: 120.w,
              height: 35.h,
              onQtyTap: () {
                Get.bottomSheet(
                  ProductQuantitySheet(
                    page: 'Quick Report',
                    index: widget.index,
                    product: widget.product,
                  ),
                  isScrollControlled: true,
                );
              },
              onQtyChanged: (val, totalQty) {
                setState(() {
                  for (ProductCollectionData collection
                      in controller.collectionList) {
                    collection.products?.forEach(
                      (product) {
                        if (product.id == widget.product.id) {
                          product.selectedQuantity = val;
                        }
                      },
                    );
                  }
                  controller.onChangeQtyFunc(val, widget.product);
                  widget.product.selectedQuantity = val;
                });
              },
              initialValue: widget.product.selectedQuantity,
            ).paddingOnly(bottom: 15),
          ],
        ),
      );
    });
  }
}
