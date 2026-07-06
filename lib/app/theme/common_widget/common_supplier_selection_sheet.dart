import 'package:flutter/cupertino.dart';

import '../../../exports.dart';
import '../../../main.dart';
import '../../data/models/supplier_model.dart';
import '../../data/repositories/supplier_repository.dart';
import '../../modules/create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../modules/create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../modules/create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';
import '../../modules/supplier_page/views/create_supplier_page.dart';

class CommonSupplierSelectionSheet extends StatefulWidget {
  final String page;
  const CommonSupplierSelectionSheet({super.key, required this.page});

  @override
  State<CommonSupplierSelectionSheet> createState() =>
      _CommonSupplierSelectionSheetState();
}

class _CommonSupplierSelectionSheetState
    extends State<CommonSupplierSelectionSheet> {
  TextEditingController supplierNameController = TextEditingController();
  late CreatePurchaseRecordPageController createPurchaseRecordPageController;
  late CreatePurchaseReturnPageController createPurchaseReturnPageController;
  late CreatePurchaseListPageController createPurchaseListPageController;

  initializeController() {
    if (widget.page == 'PurchaseOrder') {
      createPurchaseRecordPageController = Get.find();
    } else if (widget.page == 'PurchaseReturn') {
      createPurchaseReturnPageController = Get.find();
    } else if (widget.page == 'PurchaseList') {
      createPurchaseListPageController = Get.find();
    }
  }

  StreamController<SupplierModel> streamController =
      StreamController<SupplierModel>();
  Stream<SupplierModel> get supplierDataStream => streamController.stream;

  final _supplierData = <SupplierData>[].obs;
  List<SupplierData> get supplierData => _supplierData.value;
  set supplierData(List<SupplierData> value) => _supplierData.value = value;

  final _searchedSupplier = <SupplierData>[].obs;
  List<SupplierData> get searchedSupplier => _searchedSupplier.value;
  set searchedSupplier(List<SupplierData> value) =>
      _searchedSupplier.value = value;

  getAllSupplier() async {
    try {
      SupplierModel res = await SupplierRepository.getAllBusinessSupplier(
          id: StorageService.getBusinessId());
      supplierData = res.data?.suppliers ?? [];
      searchedSupplier = supplierData;
      streamController.sink.add(res);
      setState(() {});
    } on DioException catch (e) {
      log('GET ALL SUPPLIER == DIO EXCEPTION == $e');
    } catch (e) {
      log('GET ALL SUPPLIER == ERROR == $e');
    }
  }

  searchSupplier(String searchText) {
    try {
      List<SupplierData> results = [];
      if (searchText.isEmpty) {
        results = supplierData;
      } else {
        results = supplierData
            .where((ele) => (ele.name ?? '')
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      searchedSupplier = results;
      setState(() {});
    } catch (e) {
      log('SEARCH SUPPLIER == ERROR == $e');
    }
  }

  @override
  void initState() {
    initializeController();
    super.initState();
  }

  bool isSupplierSelected(SupplierData? data) {
    if (data != null) {
      String id = data.id ?? '';
      switch (widget.page) {
        case 'PurchaseOrder':
          return id == createPurchaseRecordPageController.selectedsupplierId;
        case 'PurchaseReturn':
          return id == createPurchaseReturnPageController.selectedSupplierId;
        default:
          return id == createPurchaseListPageController.selectedSupplierId;
      }
    } else {
      return false;
    }
  }

  selectSupplier(SupplierData? data) {
    if (data != null) {
      String id = data.id ?? '';
      String name = data.name ?? '';
      switch (widget.page) {
        case 'PurchaseOrder':
          createPurchaseRecordPageController.selectedsupplierId = id;
          createPurchaseRecordPageController.supplierNameController.text = name;
          createPurchaseRecordPageController.issupplierSelected = true;
          createPurchaseRecordPageController.update();
          break;
        case 'PurchaseReturn':
          createPurchaseReturnPageController.selectedSupplierId = id;
          createPurchaseReturnPageController.supplierNameController.text = name;
          createPurchaseReturnPageController.isSupplierSelected = true;
          createPurchaseReturnPageController.update();
          break;
        case 'PurchaseList':
          createPurchaseListPageController.selectedSupplierId = id;
          createPurchaseListPageController.supplierNameController.text = name;
          createPurchaseListPageController.isSupplierSelected = true;
          createPurchaseListPageController.update();
          break;
      }
      appController.closeKeyboard();
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Container(
        height: MediaQuery.of(context).size.height - 70.h,
        width: Get.size.width,
        margin: EdgeInsets.only(top: 100.h),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CupertinoButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: const Text('Cancel'),
                ),
                CupertinoButton(
                  onPressed: () {
                    if (widget.page == 'PurchaseOrder') {
                      Get.to(
                        () => CreateSupplierPageView(
                          fromAdd: true,
                          page: widget.page,
                        ),
                      );
                    } else if (widget.page == 'PurchaseReturn') {
                      Get.to(
                        () => CreateSupplierPageView(
                          fromAdd: true,
                          page: widget.page,
                        ),
                      );
                    } else if (widget.page == 'PurchaseList') {
                      Get.to(
                        () => CreateSupplierPageView(
                          fromAdd: true,
                          page: widget.page,
                        ),
                      );
                    }
                    searchSupplier('');
                    supplierNameController.clear();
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
                        'Add Supplier',
                        style: TextStyles.medium(
                          20.sp,
                          fontColor: AppColors.green,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Text(
              'Suppliers',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ).paddingOnly(left: 15),
            CommonTextFieldIos(
              hintText: 'Search supplier',
              controller: supplierNameController,
              prefixIcon: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.search_rounded,
                  color: AppColors.grey929da9,
                  size: 25.sp,
                ),
              ),
              onChanged: (p0) {
                searchSupplier(p0);
              },
              fillColor: AppColors.grayDividerColor,
            ).paddingAll(10),
            Expanded(
              child: StreamBuilder<SupplierModel>(
                  stream: supplierDataStream,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Text('Error fetching data');
                    } else if (snapshot.hasData) {
                      return searchedSupplier.isNotEmpty
                          ? Scrollbar(
                              child: ListView.separated(
                              shrinkWrap: true,
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w),
                                  child: const Divider(color: AppColors.f1f1f1),
                                );
                              },
                              itemCount: searchedSupplier.length,
                              itemBuilder: (BuildContext context, int index) {
                                SupplierData data = searchedSupplier[index];
                                return InkWell(
                                  onTap: () {
                                    selectSupplier(data);
                                    setState(() {});
                                  },
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15.sp),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          isSupplierSelected(data)
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_off,
                                          color: isSupplierSelected(data)
                                              ? AppColors.green
                                              : AppColors.grey929da9,
                                          size: 24.sp,
                                        ),
                                        Gap(12.w),
                                        CircleAvatar(
                                          radius: 25.r,
                                          backgroundColor: getRandomColor(),
                                          child: Text(
                                            appController.getFirstLetter(
                                                data.name ?? ''),
                                            style: TextStyles.bold(
                                              16.sp,
                                              fontColor: AppColors.white,
                                            ),
                                          ),
                                        ),
                                        Gap(10.w),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.name ?? '',
                                                style: TextStyles.medium(
                                                  18.sp,
                                                  fontColor: AppColors.black,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Gap(2.w),
                                              (data.mobileNumber != null &&
                                                      data.mobileNumber!
                                                          .isNotEmpty)
                                                  ? Text(
                                                      data.mobileNumber ?? '',
                                                      style: TextStyles.medium(
                                                        16.sp,
                                                        fontColor: AppColors
                                                            .grey929da9,
                                                      ),
                                                    )
                                                  : const SizedBox.shrink(),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ))
                          : const Center(
                              child: Text('No Supplier Found.'),
                            );
                    } else {
                      getAllSupplier();
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
