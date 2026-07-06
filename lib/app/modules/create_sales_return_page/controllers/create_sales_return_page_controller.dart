import 'dart:convert';

import '../../../../exports.dart';
import '../../../data/models/all_product_reaponse.dart';
import '../../../data/models/get_single_sales_return_model.dart';
import '../../../data/models/invoice_list_response_model.dart';
import '../../../data/repositories/common_repository.dart';
import '../../../data/repositories/sales_return_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../common_preview_update_delete_page/common_preview_update_delete_view.dart';
import '../../sales_return_page/controllers/sales_return_page_controller.dart';
import '../views/create_sales_return_page_view.dart';

class CreateSalesReturnPageController extends GetxController {
  TextEditingController addNoteEditingController = TextEditingController();
  TextEditingController productsController = TextEditingController();
  TextEditingController clientNameController = TextEditingController();
  TextEditingController invoiceNameController = TextEditingController();
  TextEditingController salesReturnNumberController = TextEditingController();
  TextEditingController salesReturnDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final _filteredProduct = <Product>[].obs;
  List<Product> get filteredProduct => _filteredProduct.value;
  set filteredProduct(List<Product> value) => _filteredProduct.value = value;

  final _totalProductSubTotal = 0.0.obs;
  get totalProductSubTotal => _totalProductSubTotal.value;
  set totalProductSubTotal(value) => _totalProductSubTotal.value = value;

  final _isOpenAllProducts = false.obs;
  bool get isOpenAllProducts => _isOpenAllProducts.value;
  set isOpenAllProducts(bool value) => _isOpenAllProducts.value = value;

  final _selectedProductId = Rx<String?>(null);
  get selectedProductId => _selectedProductId.value;
  set selectedProductId(value) => _selectedProductId.value = value;

  final _filteredInvoice = <InvoiceData>[].obs;
  List<InvoiceData> get filteredInvoice => _filteredInvoice.value;
  set filteredInvoice(List<InvoiceData> value) =>
      _filteredInvoice.value = value;

  List<Product>? product;

  final _selectedClientId = Rx<String?>(null);
  get selectedClientId => _selectedClientId.value;
  set selectedClientId(value) => _selectedClientId.value = value;

  final _selectedInvoiceId = Rx<String?>(null);
  get selectedInvoiceId => _selectedInvoiceId.value;
  set selectedInvoiceId(value) => _selectedInvoiceId.value = value;

  final _isInvoiceSelected = false.obs;
  bool get isInvoiceSelected => _isInvoiceSelected.value;
  set isInvoiceSelected(bool value) => _isInvoiceSelected.value = value;

  final _isClientSelected = false.obs;
  bool get isClientSelected => _isClientSelected.value;
  set isClientSelected(bool value) => _isClientSelected.value = value;

  final _salesReturnNumber = ''.obs;
  String get salesReturnNumber => _salesReturnNumber.value;
  set salesReturnNumber(String value) => _salesReturnNumber.value = value;

  final _salesReturnDate = DateTime.now().obs;
  DateTime? get salesReturnDate => _salesReturnDate.value;
  set salesReturnDate(DateTime? value) => _salesReturnDate.value = value!;

  var argData = Get.arguments;
  // SalesData? argData = Get.arguments;

  calculateProductSubTotal() {
    double subTotal = 0.0;

    for (Product product in filteredProduct) {
      if (product.isSelected == true) {
        subTotal += double.parse(product.sellingPrice?.toString() ?? '0.0') *
            (product.selectedQuantity ?? 0);
      }
    }

    totalProductSubTotal = subTotal;
    update();
  }

  void onProductsReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    Product product = filteredProduct.removeAt(oldIndex);
    filteredProduct.insert(newIndex, product);
    update();
  }

  String? validator(String? val, String type) {
    if (val!.isEmpty) {
      return '$type is Required';
    } else if (type == 'Client' && selectedClientId == null) {
      return 'Select valid client';
    } else if (type == 'Product' &&
        filteredProduct.every((e) => e.isSelected == false)) {
      return 'Product is Required';
    }
    return null;
  }

  fetchInvoiceProducts({required String invoiceId}) async {
    try {
      for (InvoiceData element in appController.businessInvoiceList) {
        if (element.id == invoiceId) {
          for (ProductItem product in element.productItems ?? []) {
            filteredProduct.add(
              Product(
                id: product.productId,
                title: product.product,
                selectedQuantity: int.parse(product.quantity ?? '0'),
                sellingPrice: num.parse(product.price ?? '0'),
              ),
            );
          }
        }
      }
    } catch (e) {
      log('FETCH INVOICE PRODUCTS  :: ERROR => $e');
    }
  }

  void editSalesReturnNumber() {
    Get.bottomSheet(
      const EditSalesReturnNumberBottomsheetView(),
      isScrollControlled: true,
    );
  }

  onPressEditSalesReturn() {
    salesReturnNumber = salesReturnNumberController.text;
    update();
    Get.back();
  }

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  Future<void> pickSalesReturnDate() async {
    DateTime? pickedDate = salesReturnDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: salesReturnDate ?? DateTime.now());
    if (pickedDate != null) {
      salesReturnDate = pickedDate;
      salesReturnDateController.text =
          DateFormat('yMMMMd').format(salesReturnDate!);
    }
  }

  previewSalesReturn(ProgressLoader pl) async {
    await pl.show();
    try {
      List<Map<String, dynamic>> salesReturnProduct = [];
      for (Product element in filteredProduct) {
        if (element.isSelected == true) {
          salesReturnProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.sellingPrice,
          });
        }
      }
      Map<String, dynamic> data = {
        'business': StorageService.getBusinessId(),
        if (salesReturnDate != null) 'salesReturnDate': salesReturnDate,
        if (salesReturnNumber.isNotEmpty)
          'salesReturnNumber': salesReturnNumber.toString(),
        if (selectedClientId != null) 'client': selectedClientId.toString(),
        if (salesReturnProduct.isNotEmpty)
          'productItems': jsonEncode(salesReturnProduct),
        if (totalProductSubTotal != null)
          'productSubTotal': totalProductSubTotal,
        if (totalProductSubTotal != 0.0) 'subtotal': totalProductSubTotal,
        if (totalProductSubTotal != 0.0) 'total': totalProductSubTotal,
        if (selectedInvoiceId != null) 'salesName': selectedInvoiceId,
        if (salesReturnDate != null) 'dueDate': salesReturnDate,
        if (addNoteEditingController.text.isNotEmpty)
          'note': addNoteEditingController.text,
      };
      Response? res = await CommonRepository.invoicePreview(
        data: data,
        apiEndPoint: ApiEndpoint.salesReturnPreview,
      );
      await pl.hide();
      if (res?.data['imageUrl1'] != null) {
        Get.toNamed(Routes.PREVIEW_PAGE, arguments: res?.data['imageUrl1']);
      } else {
        showSnackBar(
          title: 'Sales Return',
          message: res?.data['message'] ?? 'Preview page not found',
          bgColor: AppColors.red,
        );
      }
      await pl.hide();
    } on DioException catch (e) {
      log('PREVIEW SALES RETURN ## ERROR ## $e');
      await pl.hide();
      showSnackBar(
        title: 'Sales Return',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('PREVIEW SALES RETURN ## ERROR ## $e');
    }
  }

  createSalesReturn(BuildContext context, ProgressLoader pl) async {
    await pl.show();
    try {
      List<Map<String, dynamic>> salesReturnProduct = [];
      for (Product product in filteredProduct) {
        if (product.isSelected == true) {
          salesReturnProduct.add(
            {
              'product': product.id.toString(),
              'quantity': product.selectedQuantity.toString(),
              'price': product.sellingPrice ?? 0,
            },
          );
        }
      }

      Response? res = await SalesReturnRepository.createSalesReturn(
        data: {
          'business': StorageService.getBusinessId(),
          'salesReturnDate': salesReturnDate,
          if (salesReturnNumber.isNotEmpty)
            'salesReturnNumber': salesReturnNumber.toString(),
          'client': selectedClientId.toString(),
          'productItems': jsonEncode(salesReturnProduct),
          'productSubTotal': totalProductSubTotal,
          'subtotal': totalProductSubTotal,
          'total': totalProductSubTotal,
          'salesName': selectedInvoiceId,
          'dueDate': salesReturnDate,
          if (addNoteEditingController.text.isNotEmpty)
            'note': addNoteEditingController.text,
        },
      );
      SalesReturnPageController salesReturnController = Get.find();
      await salesReturnController.getAllSalesReturn();
      GetSingleSalesReturnModel salesReturn =
          await SalesReturnRepository.getSalesReturnById(
        salesReturnId: res?.data['data']['_id'],
      );
      await pl.hide();
      Get.back();
      showSnackBar(
          title: 'Sales Return',
          message:
              '${res?.data['message'] ?? 'Sales Return Created Successfully'}');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CommonPreviewUpdateDeleteView(
            templateUrl: salesReturn.data?.templateUrl ?? '',
            pageType: 'Sales Return',
            dueDate: salesReturn.data?.dueDate ?? DateTime.now(),
            typeNumber: salesReturn.data?.salesReturnNumber ?? '',
            status: (salesReturn.data?.isPaid ?? false) ? 'Clear' : 'Not Clear',
            clientName: salesReturn.data?.client?.name ?? '',
            totalAmount: salesReturn.data?.total.toString(),
            typesData: salesReturn.data,
            fromCreate: true,
          ),
        ),
      );
    } on DioException catch (e) {
      await pl.hide();
      if (e.response?.statusCode == 403) {
        showGuestAlertDailoge();
      } else {
        showSnackBar(
          title: 'Sales Return',
          message: e.response?.data['message'] ?? 'Something went wrong.',
          bgColor: AppColors.red,
        );
      }
    } catch (e) {
      await pl.hide();
      // log('CREATE SALES RETURN :: ERROR => $e');
      return Exception(e);
    }
  }

  updateSalesReturn(ProgressLoader pl) async {
    await pl.show();
    try {
      List<Map<String, dynamic>> salesReturnProduct = [];
      for (var element in filteredProduct) {
        if (element.isSelected == true) {
          salesReturnProduct.add({
            'product': element.id.toString(),
            'quantity': element.selectedQuantity.toString(),
            'price': element.sellingPrice ?? 0,
          });
        }
      }

      Response? res = await SalesReturnRepository.updateSalesReturn(
        salesReturnId: argData?.id ?? '',
        data: {
          'business': StorageService.getBusinessId(),
          'dueDate': salesReturnDate,
          if (salesReturnNumber.isNotEmpty)
            'salesReturnNumber': salesReturnNumber.toString(),
          'supplier': selectedClientId.toString(),
          'productItems': jsonEncode(salesReturnProduct),
          'productSubTotal': totalProductSubTotal,
          'subtotal': totalProductSubTotal,
          'total': totalProductSubTotal,
          'salesName': selectedInvoiceId,
          'note': addNoteEditingController.text.isEmpty
              ? null
              : addNoteEditingController.text,
        },
      );
      SalesReturnPageController salesReturnController = Get.find();
      await salesReturnController.getAllSalesReturn();
      await pl.hide();
      Get.back();
      showSnackBar(
        title: 'Sales Return',
        message:
            '${res?.data['message'] ?? 'Sales Return Updated Successfully'}',
      );
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Sales Return',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('UPDATE SALES RETURN == ERROR == $e');
    }
  }

  setSalesReturnData(ProgressLoader pl) async {
    await pl.show();
    try {
      if (argData != null) {
        if (argData?.productItems != null) {
          for (var element in argData?.productItems ?? []) {
            for (Product ele in filteredProduct) {
              if (ele.id == element.productId) {
                ele.isSelected = true;
              }
            }
          }
        }

        salesReturnDate = argData?.dueDate ?? DateTime.now();
        salesReturnDateController.text =
            DateFormat('yMMMMd').format(salesReturnDate ?? DateTime.now());
        salesReturnNumber = argData?.salesReturnNumber ?? '';
        salesReturnNumberController.text = argData?.salesReturnNumber ?? '';
        selectedInvoiceId = argData?.salesName?.id ?? '';
        invoiceNameController.text = argData?.salesName?.invoiceNumber ?? '';
        isInvoiceSelected = true;
        selectedClientId = argData?.client?.id ?? '';
        clientNameController.text = argData?.client?.name ?? '';
        isClientSelected = true;
        totalProductSubTotal = double.parse(argData?.productSubTotal ?? '0.0');
        addNoteEditingController.text = argData?.note ?? '';
        calculateProductSubTotal();
        await pl.hide();
        update();
      }
    } catch (e) {
      await pl.hide();
      log('SALES RETURN ## SET DATA ERROR ## $e');
    }
  }

  void filterInvoices() {
    String query = invoiceNameController.text.toLowerCase();
    filteredInvoice = appController.businessInvoiceList.where((invoice) {
      String nameLower = invoice.invoiceNumber?.toLowerCase() ?? '';
      return nameLower.contains(query);
    }).toList();
    update();
  }

  @override
  void onInit() {
    filteredInvoice = appController.businessInvoiceList;
    invoiceNameController.addListener(filterInvoices);
    super.onInit();
  }

  @override
  void onClose() {
    invoiceNameController.removeListener(filterInvoices);
    super.onClose();
  }
}
