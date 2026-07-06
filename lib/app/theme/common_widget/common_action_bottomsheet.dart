import '../../../exports.dart';
import '../../data/models/all_product_reaponse.dart';
import '../../data/models/all_service_response_model.dart';
import '../../data/models/product_collection_response_model.dart';
import '../../data/models/request/service_collection_response_model.dart';
import '../../modules/product_list_page/controllers/product_list_page_controller.dart';
import '../../modules/service_list_page/controllers/service_list_page_controller.dart';
import 'common_delete_warning_bottomsheet.dart';

class CommonActionBottomsheetView extends StatefulWidget {
  Product? product;
  ProductCollectionData? productCollectionData;
  ServiceData? service;
  ServiceCollectionData? serviceCollectionData;
  String? page;
  String? paymentMethod;
  void Function()? onDelete;
  bool? isFromCollection;
  String? collectionId;

  CommonActionBottomsheetView(
      {super.key,
      this.page,
      this.product,
      this.service,
      this.productCollectionData,
      this.serviceCollectionData,
      this.paymentMethod,
      this.isFromCollection,
      this.collectionId,
      this.onDelete});

  @override
  State<CommonActionBottomsheetView> createState() =>
      _CommonActionBottomsheetViewState();
}

class _CommonActionBottomsheetViewState
    extends State<CommonActionBottomsheetView> {
  late ProductListPageController productListPageController;
  late ServiceListPageController serviceListPageController;
  ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);

  initController() {
    log(widget.isFromCollection.toString());
    if (widget.page == 'Product' || widget.page == 'Product Collection') {
      productListPageController = Get.find<ProductListPageController>();
    } else if (widget.page == 'Service' ||
        widget.page == 'Service Collection') {
      serviceListPageController = Get.find<ServiceListPageController>();
    }
  }

  onPressedDelete() {
    Get.back();
    Get.bottomSheet(
      CommonDeleteWarningBottomSheet(
        onCancel: () {
          Get.back();
        },
        onClose: () {
          Get.back();
        },
        onDelete: () async {
          /// THIS GET.BACK IS FOR HIDE DELETE WARNING BOTTOMSHEET
          Get.back();
          if (widget.page == 'Product') {
            await productListPageController.deleteProduct(
              pl,
              productID: widget.product!.id!,
              isFromCollection: widget.isFromCollection!,
              collectionID: widget.collectionId,
            );
          } else if (widget.page == 'Product Collection') {
            await productListPageController.deleteProductCollection(
              pl,
              collectionID: widget.productCollectionData!.id!,
            );
          } else if (widget.page == 'Service') {
            await serviceListPageController.deleteService(
              pl,
              serviceID: widget.service!.id!,
              isFromCollection: widget.isFromCollection!,
              collectionID: widget.collectionId,
            );
          } else if (widget.page == 'Service Collection') {
            await serviceListPageController.deleteServiceCollection(pl,
                collectionID: widget.serviceCollectionData!.id!);
          } else if (widget.page == 'paymentInfo') {
            widget.onDelete == null ? null : widget.onDelete!();
            // Get.back();
          }
        },
      ),
      isScrollControlled: true,
    );
  }

  onPressedEditDetails() {
    if (widget.page == 'Product') {
      Get.offNamed(
        Routes.PRODUCT_CREATE_PAGE,
        arguments: [widget.product, 'Inventory'],
      );
    } else if (widget.page == 'Product Collection') {
      Get.offNamed(
        Routes.CREATE_COLLECTION_PAGE,
        arguments: widget.productCollectionData,
      );
    } else if (widget.page == 'Service') {
      Get.offNamed(
        Routes.SERVICE_CREATE_PAGE,
        arguments: [widget.service, 'Inventory'],
      );
    } else if (widget.page == 'Service Collection') {
      Get.offNamed(
        Routes.SERVICE_CREATE_COLLECTION_PAGE,
        arguments: widget.serviceCollectionData,
      );
    }
  }

  @override
  void initState() {
    initController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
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
          if (widget.page != 'paymentInfo')
            GestureDetector(
              onTap: onPressedEditDetails,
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
                        child: Assets.icons.editPenWhite
                            .svg(color: AppColors.green, height: 25, width: 25),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Edit',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
          if (widget.page != 'paymentInfo') Gap(10.h),
          GestureDetector(
            onTap: onPressedDelete,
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
                      child: Assets.icons.delete
                          .svg(color: AppColors.green, height: 25, width: 25),
                    ),
                  ),
                  Gap(30.w),
                  Text(
                    'Delete',
                    style: TextStyles.semiBold(20.sp),
                  )
                ],
              ),
            ),
          ),
          Gap(20.h)
        ],
      ),
    ));
  }
}
