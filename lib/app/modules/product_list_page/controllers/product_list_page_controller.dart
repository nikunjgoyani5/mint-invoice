import 'dart:convert';
import '../../../data/repositories/batch_and_expiry_repository.dart';
import '../../../data/models/batch_model.dart';
import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../data/repositories/product_collection_repository.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../theme/common_widget/common_action_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';
import '../../create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';
import '../views/batch/create_batch_view.dart';
import '../views/batch_bottomsheet.dart';
import '../views/product_list_page_view.dart';
import '../views/product_quantity_sheet.dart';

class ProductListPageController extends GetxController {
  final searchController = TextEditingController();

  final _isProductSelected = 'Product'.obs;

  String get isProductSelected => _isProductSelected.value;

  set isProductSelected(String value) => _isProductSelected.value = value;

  final _isBatchSelected = 'Batch'.obs;

  String get isBatchSelected => _isBatchSelected.value;

  set isBatchSelected(String value) => _isBatchSelected.value = value;

  final _isSearchBarOpen = false.obs;

  bool get isSearchBarOpen => _isSearchBarOpen.value;

  set isSearchBarOpen(bool value) => _isSearchBarOpen.value = value;

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  set isLoading(bool value) => _isLoading.value = value;

  final _page = 1.obs;

  int get page => _page.value;

  set page(int value) => _page.value = value;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _selectedCollection = <ProductCollectionViewModel>[].obs;

  List<ProductCollectionViewModel> get selectedCollection =>
      _selectedCollection.value;

  set selectedCollection(List<ProductCollectionViewModel> value) =>
      _selectedCollection.value = value;

  final _isLoadCollection = false.obs;

  bool get isLoadCollection => _isLoadCollection.value;

  set isLoadCollection(bool value) => _isLoadCollection.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _isSearchBatch = false.obs;

  bool get isSearchBatch => _isSearchBatch.value;

  set isSearchBatch(bool value) => _isSearchBatch.value = value;

  var data = Get.arguments;

  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late CreateDeliveryNotePageController createDeliveryPageController;
  late CreatePurchaseRecordPageController createPurchaseRecordPageController;
  late CreatePurchaseReturnPageController createPurchaseReturnPageController;
  late CreatePurchaseListPageController createPurchaseListPageController;

  controllerInitialize() {
    if (data == 'Estimate') {
      createEstimatePageController = Get.find<CreateEstimatePageController>();
      // createEstimatePageController = Get.put(CreateEstimatePageController());
    } else if (data == 'Delivery') {
      createDeliveryPageController =
          Get.find<CreateDeliveryNotePageController>();
    } else if (data == 'Purchase') {
      createPurchaseRecordPageController =
          Get.find<CreatePurchaseRecordPageController>();
    } else if (data == 'Purchase Return') {
      createPurchaseReturnPageController =
          Get.find<CreatePurchaseReturnPageController>();
    } else if (data == 'Purchase List') {
      createPurchaseListPageController =
          Get.find<CreatePurchaseListPageController>();
    } else if (data == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('product_listing_screen', {});
    // appController.businessProducts.clear();
    getAllCollectionOfProduct();
    searchProductList('');
    log('========== $data');
    // scrollController.addListener(paginationFunc);
    controllerInitialize();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  AllProductCollectionResponseModel? collectionData;

  Future<void> getAllCollectionOfProduct() async {
    isLoadCollection = true;
    try {
      final res = await ProductCollectionRepository.getAllCollection(
          businessId: StorageService.getBusinessId());
      collectionData = res;
      collectionList = res?.data ?? [];
      isLoadCollection = false;
      update();
    } catch (e) {
      isLoadCollection = false;
      if (e is DioException) {
        log('CREATE PRODUCT-COLLECTION :: DIO ERROR :: ${e.error}');
      } else {
        log('CREATE PRODUCT-COLLECTION ERROR :: $e');
      }
    }
  }

  List<ProductCollectionData> collectionList = [];

  searchCollectionList(String searchText) {
    try {
      if (searchText.isEmpty) {
        collectionList = collectionData?.data ?? [];
      } else {
        collectionList = collectionData?.data
                ?.where((element) => (element.name ?? '')
                    .toLowerCase()
                    .contains(searchText.toLowerCase()))
                .toList() ??
            [];
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  List<Product> productList = [];

  searchProductList(String searchText) {
    try {
      if (searchText.isEmpty) {
        productList = appController.businessProducts;
      } else {
        productList = appController.businessProducts
            .where((element) =>
                element.title!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  searchCollectionProduct(String searchText, index) {
    try {
      if (searchText.isEmpty) {
        selectedCollection[0].product = collectionData!.data![index].products;
      } else {
        selectedCollection[0].product = collectionData!.data![index].products!
            .where((element) =>
                element.title!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  // void visibleSearchbar() {
  //   isSearchBarOpen = !isSearchBarOpen;
  // }

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
  }

  void openCollectionProductList(
      List<Product> product, String collectionName, index,
      {String? collectionID}) {
    selectedCollection.clear();
    for (var element in product) {
      for (var product in appController.businessProducts) {
        if (element.id == product.id) {
          element.selectedQuantity = product.selectedQuantity;
          update();
        }
      }
    }
    selectedCollection.add(
      ProductCollectionViewModel(product: product, name: collectionName),
    );
    Get.to(() => CollectionProductListPageView(
          index: index,
          collectionID: collectionID,
        ));
  }

  void onLongPresseed(Product product,
      {bool isFromCollection = false, String? collectionID}) {
    Get.bottomSheet(
      CommonActionBottomsheetView(
        product: product,
        page: 'Product',
        isFromCollection: isFromCollection,
        collectionId: collectionID,
      ),
      isScrollControlled: true,
    );
  }

  void onCollectionLongPressed(ProductCollectionData collection) {
    Get.bottomSheet(
      CommonActionBottomsheetView(
        productCollectionData: collection,
        page: 'Product Collection',
      ),
      isScrollControlled: true,
    );
  }

  deleteProduct(
    ProgressLoader pl, {
    required String productID,
    bool isFromCollection = false,
    String? collectionID,
  }) async {
    await pl.show();
    try {
      if (isFromCollection == false) {
        await ProductRepository.deleteProduct(productId: productID);
        await appController.getAllProductsOfCurrentBusiness('');
        await getAllCollectionOfProduct();
        appController.update();
        if (data.toString().toLowerCase() == 'invoice') {
          CreateInvoicePageController invoiceController = Get.find();
          invoiceController.selectedProducts
              .removeWhere((e) => e.id == productID);
          await invoiceController.setProduct();
          invoiceController.calculationProductSubTotal();
          invoiceController.isAddDiscount = false;
          invoiceController.discountController.clear();
          invoiceController.flatAmountController.clear();
          invoiceController.totalDiscount = 0.0;
          invoiceController.onChangedDiscountValue(
              (invoiceController.totalProductSubTotal +
                  invoiceController.totalServiceSubTotal),
              '0',
              'discount');
          invoiceController.update();
        } else if (data.toString().toLowerCase() == 'estimate') {
          CreateEstimatePageController estimateController = Get.find();
          estimateController.selectedProducts
              .removeWhere((e) => e.id == productID);
          await estimateController.setProduct();
          estimateController.calculationProductSubTotal();

          estimateController.isAddDiscount = false;
          estimateController.discountController.clear();
          estimateController.flatAmountController.clear();
          estimateController.totalDiscount = 0.0;
          estimateController.onChangedDiscountValue(
              (estimateController.totalProductSubTotal +
                  estimateController.totalServiceSubTotal),
              '0',
              'discount');
          estimateController.update();
        } else if (data.toString().toLowerCase() == 'delivery') {
          CreateDeliveryNotePageController deliveryController = Get.find();
          deliveryController.selectedProducts
              .removeWhere((e) => e.id == productID);
          await deliveryController.setProduct();
          deliveryController.calculationProductSubTotal();
          deliveryController.update();
        } else if (data.toString().toLowerCase() == 'purchase') {
          CreatePurchaseRecordPageController purchaseController = Get.find();
          purchaseController.selectedProducts
              .removeWhere((e) => e.id == productID);
          await purchaseController.setProduct();
          purchaseController.calculationProductSubTotal();
          purchaseController.update();
        } else if (data.toString().toLowerCase() == 'purchase list') {
          CreatePurchaseListPageController purchaseListController = Get.find();
          purchaseListController.selectedProducts
              .removeWhere((e) => e.id == productID);
          await purchaseListController.setProduct();
          purchaseListController.calculationProductSubTotal();
          purchaseListController.update();
        }
        await pl.hide();
        appController.showToast('Product deleted successfully');
        update();
      } else {
        await ProductRepository.deleteProductOfCollection(
          collectionID: collectionID!,
          data: {
            'products': [productID],
          },
        );
        await getAllCollectionOfProduct();
        await pl.hide();
        update();
        Get.back();
        appController.showToast('Product deleted successfully');
      }
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  deleteProductCollection(
    ProgressLoader pl, {
    required String collectionID,
  }) async {
    try {
      await pl.show();
      await ProductCollectionRepository.deleteCollection(
        collectionId: collectionID,
      );
      await pl.hide();
      await getAllCollectionOfProduct();
      update();
      appController.showToast('Collection Deleted Successfully');
      // showSnackBar(
      //     title: 'Collection', message: 'Collection Deleted Successfully');
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  /// NEEL
  onChangeQtyFunc(int val, Product product) {
    if (data == 'Estimate') {
      if (createEstimatePageController.discountController.text.isNotEmpty ||
          createEstimatePageController.flatAmountController.text.isNotEmpty) {
        createEstimatePageController.discountController.clear();
        createEstimatePageController.flatAmountController.clear();
        createEstimatePageController.isAddDiscount = false;
      }
      if (createEstimatePageController.selectedProducts.isEmpty) {
        if (val > 0) {
          createEstimatePageController.selectedProducts.add(product);

          for (var element in createEstimatePageController.selectedProducts) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createEstimatePageController.selectedProducts
            .any((element) => element.id == product.id)) {
          if (val <= 0) {
            createEstimatePageController.selectedProducts
                .removeWhere((element) => element.id == product.id);
          } else {
            for (var element in createEstimatePageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createEstimatePageController.selectedProducts.add(product);

            for (var element in createEstimatePageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected product List is Here :- ${createEstimatePageController.selectedProducts}');
      createEstimatePageController.calculationProductSubTotal(
          calcFrom: 'Product');
      update();
      createEstimatePageController.update();
    } else if (data == 'Purchase Return') {
      // if (createPurchaseReturnPageController.selectedProducts.isEmpty) {
      //   if (val > 0) {
      //     createPurchaseReturnPageController.selectedProducts.add(product);
      //     for (var element
      //         in createPurchaseReturnPageController.selectedProducts) {
      //       if (element.id == product.id) {
      //         element.selectedQuantity = val;
      //       }
      //     }
      //   }
      // } else {
      //   if (createPurchaseReturnPageController.selectedProducts
      //       .any((element) => element.id == product.id)) {
      //     if (val <= 0) {
      //       createPurchaseReturnPageController.selectedProducts
      //           .removeWhere((element) => element.id == product.id);
      //     } else {
      //       for (var element
      //           in createPurchaseReturnPageController.selectedProducts) {
      //         if (element.id == product.id) {
      //           element.selectedQuantity = val;
      //         }
      //       }
      //     }
      //   } else {
      //     if (val > 0) {
      //       createPurchaseReturnPageController.selectedProducts.add(product);
      //
      //       for (var element
      //           in createPurchaseReturnPageController.selectedProducts) {
      //         if (element.id == product.id) {
      //           element.selectedQuantity = val;
      //         }
      //       }
      //     }
      //   }
      // }
      // log('Selected product List is Here :- ${createPurchaseReturnPageController.selectedProducts}');
      // createPurchaseReturnPageController.calculationProductSubTotal();
      // update();
      // createPurchaseReturnPageController.update();
    } else if (data == 'Purchase List') {
      if (createPurchaseListPageController.selectedProducts.isEmpty) {
        if (val > 0) {
          createPurchaseListPageController.selectedProducts.add(product);
          for (var element
              in createPurchaseListPageController.selectedProducts) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createPurchaseListPageController.selectedProducts
            .any((element) => element.id == product.id)) {
          if (val <= 0) {
            createPurchaseListPageController.selectedProducts
                .removeWhere((element) => element.id == product.id);
          } else {
            for (var element
                in createPurchaseListPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createPurchaseListPageController.selectedProducts.add(product);

            for (var element
                in createPurchaseListPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected product List is Here :- ${createPurchaseListPageController.selectedProducts}');
      createPurchaseListPageController.calculationProductSubTotal();
      update();
      createPurchaseListPageController.update();
    } else if (data == 'Delivery') {
      if (createDeliveryPageController.selectedProducts.isEmpty) {
        if (val > 0) {
          createDeliveryPageController.selectedProducts.add(product);

          for (var element in createDeliveryPageController.selectedProducts) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createDeliveryPageController.selectedProducts
            .any((element) => element.id == product.id)) {
          if (val <= 0) {
            createDeliveryPageController.selectedProducts
                .removeWhere((element) => element.id == product.id);
          } else {
            for (var element in createDeliveryPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createDeliveryPageController.selectedProducts.add(product);

            for (var element in createDeliveryPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected product List is Here :- ${createDeliveryPageController.selectedProducts}');
      createDeliveryPageController.calculationProductSubTotal();
      update();
      createDeliveryPageController.update();
    } else if (data == 'Purchase') {
      if (createPurchaseRecordPageController.selectedProducts.isEmpty) {
        if (val > 0) {
          createPurchaseRecordPageController.selectedProducts.add(product);
          for (var element
              in createPurchaseRecordPageController.selectedProducts) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createPurchaseRecordPageController.selectedProducts
            .any((element) => element.id == product.id)) {
          if (val <= 0) {
            createPurchaseRecordPageController.selectedProducts
                .removeWhere((element) => element.id == product.id);
          } else {
            for (var element
                in createPurchaseRecordPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createPurchaseRecordPageController.selectedProducts.add(product);

            for (var element
                in createPurchaseRecordPageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected product List is Here :- ${createPurchaseRecordPageController.selectedProducts}');
      createPurchaseRecordPageController.calculationProductSubTotal();
      update();
      createPurchaseRecordPageController.update();
      // if (createPurchaseRecordPageController.selectedProducts.isEmpty) {
      //   if (val > 0) {
      //     createPurchaseRecordPageController.selectedProducts.add(product);
      //
      //     for (var element
      //         in createPurchaseRecordPageController.selectedProducts) {
      //       if (element.id == product.id) {
      //         element.selectedQuantity = val;
      //       }
      //     }
      //   }
      // } else {
      //   if (createPurchaseRecordPageController.selectedProducts
      //       .contains(product)) {
      //     if (val <= 0) {
      //       createPurchaseRecordPageController.selectedProducts.remove(product);
      //     } else {
      //       for (var element
      //           in createPurchaseRecordPageController.selectedProducts) {
      //         if (element == product) {
      //           element.selectedQuantity = val;
      //         }
      //       }
      //     }
      //   } else {
      //     if (val > 0) {
      //       createPurchaseRecordPageController.selectedProducts.add(product);
      //
      //       for (var element
      //           in createPurchaseRecordPageController.selectedProducts) {
      //         if (element.id == product.id) {
      //           element.selectedQuantity = val;
      //         }
      //       }
      //     }
      //   }
      // }
      // log('Selected product List is Here :- ${createPurchaseRecordPageController.selectedProducts}');
      // createPurchaseRecordPageController.calculationProductSubTotal();
      // update();
      // createPurchaseRecordPageController.update();
    } else {
      if (createInvoicePageController.discountController.text.isNotEmpty ||
          createInvoicePageController.flatAmountController.text.isNotEmpty) {
        createInvoicePageController.discountController.clear();
        createInvoicePageController.flatAmountController.clear();
        createInvoicePageController.isAddDiscount = false;
      }
      if (createInvoicePageController.selectedProducts.isEmpty) {
        if (val > 0) {
          createInvoicePageController.selectedProducts.add(product);

          for (var element in createInvoicePageController.selectedProducts) {
            if (element.id == product.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createInvoicePageController.selectedProducts
            .any((element) => element.id == product.id)) {
          if (val <= 0) {
            createInvoicePageController.selectedProducts
                .removeWhere((element) => element.id == product.id);
          } else {
            for (var element in createInvoicePageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createInvoicePageController.selectedProducts.add(product);

            for (var element in createInvoicePageController.selectedProducts) {
              if (element.id == product.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected product List is Here :- ${createInvoicePageController.selectedProducts}');
      createInvoicePageController.calculationProductSubTotal(
          calcFrom: 'Product');
      update();
      createInvoicePageController.update();
    }
  }

  setProduct() async {
    if (data == 'Inventory') {
      await appController.getAllProductsOfCurrentBusiness('');
    }
    if (data == 'Estimate') {
      createEstimatePageController.setProduct();
    } else if (data == 'Purchase List') {
      createPurchaseListPageController.setProduct();
    } else if (data == 'Delivery') {
      createDeliveryPageController.setProduct();
    } else if (data == 'Purchase') {
      createPurchaseRecordPageController.setProduct();
    } else if (data == 'Invoice') {
      createInvoicePageController.setProduct();
    }
    await getAllCollectionOfProduct();
  }

  /// ORIGINAL
  // onChangeQtyFunc(int val, Product product) {
  //   if (data == 'Estimate') {
  //     if (createEstimatePageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createEstimatePageController.selectedProducts.add(product);
  //
  //         for (var element in createEstimatePageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createEstimatePageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createEstimatePageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element in createEstimatePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createEstimatePageController.selectedProducts.add(product);
  //
  //           for (var element in createEstimatePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createEstimatePageController.selectedProducts}');
  //     createEstimatePageController.calculationProductSubTotal();
  //     update();
  //     createEstimatePageController.update();
  //   } else if (data == 'Purchase Return') {
  //     // if (createPurchaseReturnPageController.selectedProducts.isEmpty) {
  //     //   if (val > 0) {
  //     //     createPurchaseReturnPageController.selectedProducts.add(product);
  //     //     for (var element
  //     //         in createPurchaseReturnPageController.selectedProducts) {
  //     //       if (element.id == product.id) {
  //     //         element.selectedQuantity = val;
  //     //       }
  //     //     }
  //     //   }
  //     // } else {
  //     //   if (createPurchaseReturnPageController.selectedProducts
  //     //       .any((element) => element.id == product.id)) {
  //     //     if (val <= 0) {
  //     //       createPurchaseReturnPageController.selectedProducts
  //     //           .removeWhere((element) => element.id == product.id);
  //     //     } else {
  //     //       for (var element
  //     //           in createPurchaseReturnPageController.selectedProducts) {
  //     //         if (element.id == product.id) {
  //     //           element.selectedQuantity = val;
  //     //         }
  //     //       }
  //     //     }
  //     //   } else {
  //     //     if (val > 0) {
  //     //       createPurchaseReturnPageController.selectedProducts.add(product);
  //     //
  //     //       for (var element
  //     //           in createPurchaseReturnPageController.selectedProducts) {
  //     //         if (element.id == product.id) {
  //     //           element.selectedQuantity = val;
  //     //         }
  //     //       }
  //     //     }
  //     //   }
  //     // }
  //     // log('Selected product List is Here :- ${createPurchaseReturnPageController.selectedProducts}');
  //     // createPurchaseReturnPageController.calculationProductSubTotal();
  //     // update();
  //     // createPurchaseReturnPageController.update();
  //   } else if (data == 'Debit Note') {
  //     if (createDebitNotePageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createDebitNotePageController.selectedProducts.add(product);
  //         for (var element in createDebitNotePageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createDebitNotePageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createDebitNotePageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element
  //               in createDebitNotePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createDebitNotePageController.selectedProducts.add(product);
  //
  //           for (var element
  //               in createDebitNotePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createDebitNotePageController.selectedProducts}');
  //     createDebitNotePageController.calculationProductSubTotal();
  //     update();
  //     createDebitNotePageController.update();
  //   } else if (data == 'Purchase List') {
  //     if (createPurchaseListPageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createPurchaseListPageController.selectedProducts.add(product);
  //         for (var element
  //             in createPurchaseListPageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createPurchaseListPageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createPurchaseListPageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element
  //               in createPurchaseListPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createPurchaseListPageController.selectedProducts.add(product);
  //
  //           for (var element
  //               in createPurchaseListPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createPurchaseListPageController.selectedProducts}');
  //     createPurchaseListPageController.calculationProductSubTotal();
  //     update();
  //     createPurchaseListPageController.update();
  //   } else if (data == 'Delivery') {
  //     if (createDeliveryPageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createDeliveryPageController.selectedProducts.add(product);
  //
  //         for (var element in createDeliveryPageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createDeliveryPageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createDeliveryPageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element in createDeliveryPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createDeliveryPageController.selectedProducts.add(product);
  //
  //           for (var element in createDeliveryPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createDeliveryPageController.selectedProducts}');
  //     createDeliveryPageController.calculationProductSubTotal();
  //     update();
  //     createDeliveryPageController.update();
  //   } else if (data == 'Purchase') {
  //     if (createPurchaseRecordPageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createPurchaseRecordPageController.selectedProducts.add(product);
  //         for (var element
  //             in createPurchaseRecordPageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createPurchaseRecordPageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createPurchaseRecordPageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element
  //               in createPurchaseRecordPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createPurchaseRecordPageController.selectedProducts.add(product);
  //
  //           for (var element
  //               in createPurchaseRecordPageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createPurchaseRecordPageController.selectedProducts}');
  //     createPurchaseRecordPageController.calculationProductSubTotal();
  //     update();
  //     createPurchaseRecordPageController.update();
  //     // if (createPurchaseRecordPageController.selectedProducts.isEmpty) {
  //     //   if (val > 0) {
  //     //     createPurchaseRecordPageController.selectedProducts.add(product);
  //     //
  //     //     for (var element
  //     //         in createPurchaseRecordPageController.selectedProducts) {
  //     //       if (element.id == product.id) {
  //     //         element.selectedQuantity = val;
  //     //       }
  //     //     }
  //     //   }
  //     // } else {
  //     //   if (createPurchaseRecordPageController.selectedProducts
  //     //       .contains(product)) {
  //     //     if (val <= 0) {
  //     //       createPurchaseRecordPageController.selectedProducts.remove(product);
  //     //     } else {
  //     //       for (var element
  //     //           in createPurchaseRecordPageController.selectedProducts) {
  //     //         if (element == product) {
  //     //           element.selectedQuantity = val;
  //     //         }
  //     //       }
  //     //     }
  //     //   } else {
  //     //     if (val > 0) {
  //     //       createPurchaseRecordPageController.selectedProducts.add(product);
  //     //
  //     //       for (var element
  //     //           in createPurchaseRecordPageController.selectedProducts) {
  //     //         if (element.id == product.id) {
  //     //           element.selectedQuantity = val;
  //     //         }
  //     //       }
  //     //     }
  //     //   }
  //     // }
  //     // log('Selected product List is Here :- ${createPurchaseRecordPageController.selectedProducts}');
  //     // createPurchaseRecordPageController.calculationProductSubTotal();
  //     // update();
  //     // createPurchaseRecordPageController.update();
  //   } else {
  //     if (createInvoicePageController.selectedProducts.isEmpty) {
  //       if (val > 0) {
  //         createInvoicePageController.selectedProducts.add(product);
  //
  //         for (var element in createInvoicePageController.selectedProducts) {
  //           if (element.id == product.id) {
  //             element.selectedQuantity = val;
  //           }
  //         }
  //       }
  //     } else {
  //       if (createInvoicePageController.selectedProducts
  //           .any((element) => element.id == product.id)) {
  //         if (val <= 0) {
  //           createInvoicePageController.selectedProducts
  //               .removeWhere((element) => element.id == product.id);
  //         } else {
  //           for (var element in createInvoicePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       } else {
  //         if (val > 0) {
  //           createInvoicePageController.selectedProducts.add(product);
  //
  //           for (var element in createInvoicePageController.selectedProducts) {
  //             if (element.id == product.id) {
  //               element.selectedQuantity = val;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     log('Selected product List is Here :- ${createInvoicePageController.selectedProducts}');
  //     createInvoicePageController.calculationProductSubTotal();
  //     update();
  //     createInvoicePageController.update();
  //   }
  // }

  void productPagination() async {
    isLoading = true;
    page++;
    update();
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await ProductRepository.getAllProductsOfBusiness(
        id: StorageService.getBusinessId(),
        searchVal: searchController.text,
        page: '$page',
      );
      appController.businessProducts.addAll(res!.data!);
      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      log(e.toString());
    }
  }

  ScrollController scrollController = ScrollController();
  ScrollController batchScrollController = ScrollController();

  List<BatchData> allBatchList = [];
  List<BatchData> activeBatchList = [];
  List<BatchData> expiredBatchList = [];

  Future getAllProductWiseBatch(Product product, var streamController) async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await BatchAndExpiryRepository.getProductWiseBatch(
        id: StorageService.getBusinessId(),
        productId: product.id!,
        status: '',
      );
      allBatchList = res?.data ?? [];
      activeBatchList =
          allBatchList.where((e) => e.status == 'Active').toList();
      expiredBatchList =
          allBatchList.where((e) => e.status == 'Expired').toList();
      streamController.sink.add(res);
    } catch (e) {
      log(e.toString());
    }
  }

  searchBatchName(String searchText) {
    try {
      if (searchText.isEmpty) {
        activeBatchList =
            allBatchList.where((e) => e.status == 'Active').toList();
      } else {
        activeBatchList = allBatchList
            .where(
              (element) => element.name!
                  .toLowerCase()
                  .contains(searchText.toLowerCase()),
            )
            .where((e) => e.status == 'Active')
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  searchExpiredProductName(String searchText) {
    try {
      if (searchText.isEmpty) {
        expiredBatchList =
            allBatchList.where((e) => e.status == 'Expired').toList();
      } else {
        expiredBatchList = allBatchList
            .where(
              (element) => element.name!
                  .toLowerCase()
                  .contains(searchText.toLowerCase()),
            )
            .where((e) => e.status == 'Expired')
            .toList();
      }
      log(jsonEncode(expiredBatchList));
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  /// NEEL * PENDING BECAUSE API IS NOT AVAILABLE * ONLY SET METHOD
  deleteBatch(ProgressLoader pl, var streamController,
      {String? batchId, Product? product}) async {
    await pl.show();
    try {
      await BatchAndExpiryRepository.deleteBatch(id: batchId!);
      await appController.getAllProductsOfCurrentBusiness('');
      appController.update();
      await getAllProductWiseBatch(product!, streamController);
      await pl.hide();
      showSnackBar(title: 'Batch', message: 'Batch Deleted Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE BATCH - DIO EXCEPTION - ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE BATCH ERROR - $e');
    }
  }

  openBatchBottomSheet(Product product, int val) {
    Get.bottomSheet(
      BatchBottomSheet(
        onClose: () {
          Get.back();
        },
        onDiscard: () {
          Get.back();
        },
        onAddBatch: () {
          Get.back();
          Get.to(
            () => CreateBatchView(
              product: product,
              isUpdate: false,
              fromSelection: true,
              val: val,
              page: 'Product',
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }

  // paginationFunc() {
  //   if (scrollController.position.atEdge) {
  //     if (isProductSelected == true) {
  //       productPagination();
  //     }
  //   }
  // }

  openProductQtySheet({
    required int index,
    required Product product,
  }) {
    Get.bottomSheet(
      ProductQuantitySheet(
        index: index,
        page: 'Product',
        product: product,
      ),
    );
  }

  saveProductQuantity(int index, int quantity) {
    productList[index].selectedQuantity = quantity;
    if (data == 'Invoice') {
      setInvProduct();
    } else if (data == 'Estimate') {
      setEstProduct();
    } else if (data == 'Delivery') {
      setDeliveryNoteProduct();
    } else if (data == 'Purchase') {
      setPurchaseProduct();
    }
    update();
  }

  setInvProduct() {
    for (Product product in productList) {
      for (Product selectedProduct
          in createInvoicePageController.selectedProducts) {
        if (selectedProduct.id == product.id) {
          selectedProduct.selectedQuantity = product.selectedQuantity;
        }
      }
    }
    if (createInvoicePageController.discountController.text.isNotEmpty ||
        createInvoicePageController.flatAmountController.text.isNotEmpty) {
      createInvoicePageController.discountController.clear();
      createInvoicePageController.flatAmountController.clear();
      createInvoicePageController.isAddDiscount = false;
    }
    createInvoicePageController.calculationProductSubTotal(calcFrom: 'Product');
    createInvoicePageController.update();
  }

  setEstProduct() {
    for (Product product in productList) {
      for (Product selectedProduct
          in createEstimatePageController.selectedProducts) {
        if (selectedProduct.id == product.id) {
          selectedProduct.selectedQuantity = product.selectedQuantity;
        }
      }
    }
    if (createEstimatePageController.discountController.text.isNotEmpty ||
        createEstimatePageController.flatAmountController.text.isNotEmpty) {
      createEstimatePageController.discountController.clear();
      createEstimatePageController.flatAmountController.clear();
      createEstimatePageController.isAddDiscount = false;
    }
    createEstimatePageController.calculationProductSubTotal(
        calcFrom: 'Product');
    createEstimatePageController.update();
  }

  setDeliveryNoteProduct() {
    for (Product product in productList) {
      for (Product selectedProduct
          in createDeliveryPageController.selectedProducts) {
        if (selectedProduct.id == product.id) {
          selectedProduct.selectedQuantity = product.selectedQuantity;
        }
      }
    }
    createDeliveryPageController.calculationProductSubTotal();
    createDeliveryPageController.update();
  }

  setPurchaseProduct() {
    for (Product product in productList) {
      for (Product selectedProduct
          in createPurchaseRecordPageController.selectedProducts) {
        if (selectedProduct.id == product.id) {
          selectedProduct.selectedQuantity = product.selectedQuantity;
        }
      }
    }
    createPurchaseRecordPageController.calculationProductSubTotal();
    createPurchaseRecordPageController.update();
  }
}
