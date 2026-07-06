import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/product_collection_response_model.dart';
import '../../../data/repositories/product_collection_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../product_list_page/controllers/product_list_page_controller.dart';
import '../../quick_report/controllers/quick_report_controller.dart';
import '../views/product_selection_page_view.dart';

class CreateCollectionPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final photoEditingController = TextEditingController();
  final collectionNameController = TextEditingController();
  final productListController = TextEditingController();
  final searchController = TextEditingController();

  final _choosenPhotoPath = Rx<String?>(null);

  String? get choosenPhotoPath => _choosenPhotoPath.value;

  set choosenPhotoPath(String? value) => _choosenPhotoPath.value = value;

  final _selected = false.obs;

  bool get selected => _selected.value;

  set selected(bool value) => _selected.value = value;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _selectedProductList = <Product>[].obs;

  List<Product> get selectedProductList => _selectedProductList.value;

  set selectedProductList(List<Product> value) =>
      _selectedProductList.value = value;

  // final _productSelected = false.obs;
  // bool get productSelected => _productSelected.value;
  // set productSelected(bool value) => _productSelected.value = value;

  final _collectionName = ''.obs;

  get collectionName => _collectionName.value;

  set collectionName(value) => _collectionName.value = value;

  final _isSelectForEasyToAccess = false.obs;

  bool get isSelectForEasyToAccess => _isSelectForEasyToAccess.value;

  set isSelectForEasyToAccess(bool value) =>
      _isSelectForEasyToAccess.value = value;

  FocusNode collectionNameFocusNode = FocusNode();

  // ProductListPageController productListPageController =
  //     Get.put(ProductListPageController());
  // ProductListPageController productListPageController = Get.find();

  ScrollController scrollController = ScrollController();

  void addPhoto() async {
    choosenPhotoPath = await FileService.pickFileBottomsheet();
    photoEditingController.text = choosenPhotoPath ?? '';
    // photoEditingController.text = choosenPhotoPath?.split('/').last ?? '';
  }

  void addProduct() {
    Get.to(() => const ProductSelectionPageView());
  }

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
  }

  void onPressedProductListBack() {
    for (var element in appController.businessProducts) {
      if (element.isSelected == true) {
        element.isSelected = false;
      }
    }
    // productSelected =
    //     appController.businessProducts.any((e) => e.isSelected == true);
    Get.back();
  }

  void onAddProducts() {
    selectedProductList.clear();
    for (Product product in appController.businessProducts) {
      if (product.isSelected == true) {
        selectedProductList.add(product);
      }
    }
    for (var element in appController.businessProducts) {
      element.isSelected = false;
    }
    productListController.text =
        'Product${selectedProductList.length == 1 ? '' : 's'} (${selectedProductList.length})';
    Get.back();
    update();
  }

  setAddedProducts() {
    log('$selectedProductList');
    if (selectedProductList.isEmpty) {
      productList = appController.businessProducts;
      addProduct();
    } else {
      for (var product in appController.businessProducts) {
        for (var selectedProduct in selectedProductList) {
          if (selectedProduct.id == product.id) {
            product.isSelected = true;
          }
        }
      }
      addProduct();
    }
  }

  void removeSelectedProduct(int index) {
    selectedProductList.removeAt(index);
    if (selectedProductList.isNotEmpty) {
      productListController.text =
          'Product${selectedProductList.length == 1 ? '' : 's'} (${selectedProductList.length.toString()})';
    } else {
      productListController.clear();
    }
    update();
  }

  void onChangedCollectionName(String val) {
    collectionName = val;
    update();
  }

  void onChangedTick(Product product, bool val) {
    product.isSelected = val;
    update();
  }

  late ProductListPageController? productListPageController;

  void createCollection(ProgressLoader pl, String page) async {
    /*if (collectionNameController.text.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Enter Collection Name',
        bgColor: AppColors.red,
      );
    } else if (selectedProductList.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Select Product',
        bgColor: AppColors.red,
      );
    } else { */
    await pl.show();
    try {
      Map<String, dynamic> createCollectionData = {
        if (photoEditingController.text.isNotEmpty)
          'thumbnail':
              await MultipartFile.fromFile(photoEditingController.text),
        'business': StorageService.getBusinessId(),
        'name': collectionNameController.text.trim(),
        'easyAccess':
            (page == 'RapidBill') ? true : isSelectForEasyToAccess.toString(),
        'products':
            selectedProductList.map((e) => '"${e.id}"').toList().toString(),
      };

      var res = await ProductCollectionRepository.createCollection(
        data: createCollectionData,
      );
      await productListPageController?.getAllCollectionOfProduct();
      productListPageController?.update();
      if (page == 'RapidBill') {
        Get.put(QuickReportController());
      }
      await pl.hide();
      Get.back();
      showSnackBar(
        title: 'Collection',
        message: 'Collection Created Successfully',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE COLLECTION == DIO EXCEPTION == ${e.response?.data}');
      showSnackBar(
        title: 'Collection',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE COLLECTION == ERROR == $e');
    }
  }

  // }

  void updateCollection(ProgressLoader pl, String page) async {
    /*if (collectionNameController.text.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Enter Collection Name',
        bgColor: AppColors.red,
      );
    } else if (selectedProductList.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Select Product',
        bgColor: AppColors.red,
      );
    } else {*/
    await pl.show();
    try {
      Map<String, dynamic> updateCollectionData = {
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'thumbnail':
                await MultipartFile.fromFile(photoEditingController.text),
        'business': StorageService.getBusinessId(),
        'name': collectionNameController.text.trim(),
        'easyAccess':
            (page == 'RapidBill') ? true : isSelectForEasyToAccess.toString(),
        'products':
            selectedProductList.map((e) => '"${e.id}"').toList().toString(),
      };

      await ProductCollectionRepository.updateCollection(
        collectionId: collectionData!.id!,
        data: updateCollectionData,
      );
      await productListPageController?.getAllCollectionOfProduct();
      productListPageController?.update();
      if (page == 'RapidBill') {
        Get.put(QuickReportController());
      }
      await pl.hide();
      Get.back();
      showSnackBar(
        title: 'Collection',
        message: 'Collection Updated Successfully',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('UPDATE COLLECTION == DIO EXCEPTION == ${e.response?.data}');
      showSnackBar(
        title: 'Collection',
        message: e.response?.data['message'],
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE COLLECTION == ERROR == $e');
    }
  }

  // }

  List<Product> productList = appController.businessProducts;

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

  ProductCollectionData? collectionData = Get.arguments;

  setCollectionData() {
    photoEditingController.text = collectionData?.thumbnail ?? '';
    collectionName = collectionData?.name ?? '';
    collectionNameController.text = collectionName ?? '';
    selectedProductList = collectionData?.products ?? [];
    isSelectForEasyToAccess = collectionData?.easyAccess ?? false;
    if (selectedProductList.isNotEmpty) {
      productListController.text =
          'Product${selectedProductList.length == 1 ? '' : 's'} (${selectedProductList.length})';
    }
    update();
  }

  @override
  void onInit() {
    if (ProductListPageController().initialized) {
      productListPageController = Get.find<ProductListPageController>();
    } else {
      productListPageController = Get.put(ProductListPageController());
    }
    FirebaseEvents.setFirebaseEvent('create_product_collection', {});
    collectionNameFocusNode.requestFocus();
    if (collectionData != null) {
      setCollectionData();
    }
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      if (type == 'Product List') {
        if (selectedProductList.isEmpty) {
          return 'Product is Required';
        }
      }
      return '$type is Required';
    }
    return null;
  }
}
