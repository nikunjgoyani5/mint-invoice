import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/request/service_collection_response_model.dart';
import '../../../data/repositories/service_collection_repository.dart';
import '../../../data/repositories/service_repository.dart';
import '../../../theme/common_widget/common_action_bottomsheet.dart';
import '../../../utils/firebase_events.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';
import '../../service_create_page/views/service_details_view.dart';
import '../views/service_list_page_view.dart';
import '../views/service_quantity_sheet.dart';

class ServiceListPageController extends GetxController {
  TextEditingController searchCollectionServiceListController =
      TextEditingController();
  final searchController = TextEditingController();

  final _isServicesSelected = true.obs;

  bool get isServicesSelected => _isServicesSelected.value;

  set isServicesSelected(bool value) => _isServicesSelected.value = value;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _selectedCollection = <ProductCollectionViewModel>[].obs;

  List<ProductCollectionViewModel> get selectedCollection =>
      _selectedCollection.value;

  set selectedCollection(List<ProductCollectionViewModel> value) =>
      _selectedCollection.value = value;

  final _isCollectionLoad = false.obs;

  bool get isCollectionLoad => _isCollectionLoad.value;

  set isCollectionLoad(bool value) => _isCollectionLoad.value = value;

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
  }

  var data = Get.arguments;

  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late CreatePurchaseRecordPageController createPurchaseRecordPageController;
  late CreatePurchaseReturnPageController createPurchaseReturnPageController;
  late CreatePurchaseListPageController createPurchaseListPageController;

  controllerInitialize() {
    if (data == 'Estimate') {
      createEstimatePageController = Get.put(CreateEstimatePageController());
    } else if (data == 'Purchase') {
      createPurchaseRecordPageController =
          Get.put(CreatePurchaseRecordPageController());
    } else if (data == 'Purchase Return') {
      createPurchaseReturnPageController =
          Get.put(CreatePurchaseReturnPageController());
    } else if (data == 'Purchase List') {
      createPurchaseListPageController =
          Get.put(CreatePurchaseListPageController());
    } else if (data == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('service_list_screen', {});
    log('!!!!! $data !!!!!');
    // appController.businessServices.clear();
    searchServiceList('');
    controllerInitialize();
    getAllCollectionOfService();
    super.onInit();
  }

  AllServiceCollectioResponseModel? serviceCollection;

  Future<void> getAllCollectionOfService() async {
    isCollectionLoad = true;
    try {
      final res = await ServiceCollectionRepository.getAllCollectionOfService(
        businessId: StorageService.getBusinessId(),
      );
      serviceCollection = res;
      collectionList = res.data!;
      isCollectionLoad = false;
      update();
    } catch (e) {
      isCollectionLoad = false;
      if (e is DioException) {
        log('CREATE SERVICE COLLECTION :: DIO EXCEPTION :: $e');
      } else {
        log('CREATE SERVICE COLLECTION ERROR :: $e');
      }
    }
  }

  List<ServiceCollectionData> collectionList = [];

  searchCollectionList(String searchText) {
    try {
      if (searchText.isEmpty) {
        collectionList = serviceCollection!.data!;
      } else {
        collectionList = serviceCollection!.data!
            .where((element) =>
                element.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  List<ServiceData> serviceList = [];

  searchServiceList(String searchText) {
    try {
      if (searchText.isEmpty) {
        serviceList = appController.businessServices;
      } else {
        serviceList = appController.businessServices
            .where((element) =>
                element.title!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  onTapService(ServiceData service) {
    Get.to(
      () => ServiceDetailsView(
        serviceListModel: service,
        page: 'Inventory',
      ),
    );
  }

  setService() async {
    if (data == 'Estimate') {
      createEstimatePageController.setServices();
    } else if (data == 'Invoice') {
      createInvoicePageController.setServices();
    }
  }

  deleteService(
    ProgressLoader pl, {
    required String serviceID,
    bool isFromCollection = false,
    String? collectionID,
  }) async {
    await pl.show();
    try {
      if (isFromCollection == false) {
        await ServiceRepository.deleteService(serviceId: serviceID);
        await appController.getAllServicesOfCurrentBusiness();
        await getAllCollectionOfService();
        appController.update();
        if (data.toString().toLowerCase() == 'invoice') {
          CreateInvoicePageController invoiceController = Get.find();
          invoiceController.selectedServices
              .removeWhere((e) => e.id == serviceID);
          await invoiceController.setServices();
          invoiceController.calculationServiceSubTotal();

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
          estimateController.selectedServices
              .removeWhere((e) => e.id == serviceID);
          await estimateController.setServices();
          estimateController.calculationServiceSubTotal();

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
        }
        await pl.hide();
        appController.showToast('Service deleted successfully');
        update();
      } else {
        await ServiceRepository.deleteServiceOfCollection(
          collectionID: collectionID!,
          data: {
            'services': [serviceID],
          },
        );
        await getAllCollectionOfService();
        await pl.hide();
        update();
        Get.back();
        appController.showToast('Service deleted successfully');
      }
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  deleteServiceCollection(
    ProgressLoader pl, {
    required String collectionID,
  }) async {
    try {
      await pl.show();
      await ServiceCollectionRepository.deleteCollectionOfService(
        collectionId: collectionID,
      );
      await pl.hide();
      await getAllCollectionOfService();
      update();
      appController.showToast('Collection deleted successfully');
      // showSnackBar(
      //     title: 'Collection', message: 'Collection deleted successfully');
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  onChangeQtyFunc(int val, ServiceData service) {
    if (data == 'Estimate') {
      if (createEstimatePageController.discountController.text.isNotEmpty ||
          createEstimatePageController.flatAmountController.text.isNotEmpty) {
        createEstimatePageController.discountController.clear();
        createEstimatePageController.flatAmountController.clear();
        createEstimatePageController.isAddDiscount = false;
      }
      if (createEstimatePageController.selectedServices.isEmpty) {
        if (val > 0) {
          createEstimatePageController.selectedServices.add(service);
          for (var element in createEstimatePageController.selectedServices) {
            if (element.id == service.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createEstimatePageController.selectedServices
            .any((element) => element.id == service.id)) {
          if (val <= 0) {
            createEstimatePageController.selectedServices
                .removeWhere((element) => element.id == service.id);
          } else {
            for (var element in createEstimatePageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createEstimatePageController.selectedServices.add(service);
            for (var element in createEstimatePageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected Service List is Here :- ${createEstimatePageController.selectedServices}');
      createEstimatePageController.calculationServiceSubTotal(
          calcFrom: 'Service');
      update();
      createEstimatePageController.update();
    } else if (data == 'Purchase Return') {
      if (createPurchaseReturnPageController.selectedServices.isEmpty) {
        if (val > 0) {
          createPurchaseReturnPageController.selectedServices.add(service);
          for (var element
              in createPurchaseReturnPageController.selectedServices) {
            if (element.id == service.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createPurchaseReturnPageController.selectedServices
            .any((element) => element.id == service.id)) {
          if (val <= 0) {
            createPurchaseReturnPageController.selectedServices
                .removeWhere((element) => element.id == service.id);
          } else {
            for (var element
                in createPurchaseReturnPageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createPurchaseReturnPageController.selectedServices.add(service);
            for (var element
                in createPurchaseReturnPageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected Service List is Here :- ${createPurchaseReturnPageController.selectedServices}');
      createPurchaseReturnPageController.calculationServiceSubTotal();
      update();
      createPurchaseReturnPageController.update();
    } else if (data == 'Purchase List') {
      if (createPurchaseListPageController.selectedServices.isEmpty) {
        if (val > 0) {
          createPurchaseListPageController.selectedServices.add(service);
          for (var element
              in createPurchaseListPageController.selectedServices) {
            if (element.id == service.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createPurchaseListPageController.selectedServices
            .any((element) => element.id == service.id)) {
          if (val <= 0) {
            createPurchaseListPageController.selectedServices
                .removeWhere((element) => element.id == service.id);
          } else {
            for (var element
                in createPurchaseListPageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createPurchaseListPageController.selectedServices.add(service);
            for (var element
                in createPurchaseListPageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected Service List is Here :- ${createPurchaseListPageController.selectedServices}');
      createPurchaseListPageController.calculationServiceSubTotal();
      update();
      createPurchaseListPageController.update();
    } else if (data == 'Purchase') {
      if (createPurchaseRecordPageController.selectedServices.isEmpty) {
        if (val > 0) {
          createPurchaseRecordPageController.selectedServices.add(service);

          for (var element
              in createPurchaseRecordPageController.selectedServices) {
            if (element.id == service.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createPurchaseRecordPageController.selectedServices
            .contains(service)) {
          if (val <= 0) {
            createPurchaseRecordPageController.selectedServices.remove(service);
          } else {
            for (var element
                in createPurchaseRecordPageController.selectedServices) {
              if (element == service) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createPurchaseRecordPageController.selectedServices.add(service);

            for (var element
                in createPurchaseRecordPageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected Service List is Here :- ${createPurchaseRecordPageController.selectedServices}');
      createPurchaseRecordPageController.calculationServiceSubTotal();
      update();
      createPurchaseRecordPageController.update();
    } else {
      if (createInvoicePageController.discountController.text.isNotEmpty ||
          createInvoicePageController.flatAmountController.text.isNotEmpty) {
        createInvoicePageController.discountController.clear();
        createInvoicePageController.flatAmountController.clear();
        createInvoicePageController.isAddDiscount = false;
      }
      if (createInvoicePageController.selectedServices.isEmpty) {
        if (val > 0) {
          createInvoicePageController.selectedServices.add(service);

          for (var element in createInvoicePageController.selectedServices) {
            if (element.id == service.id) {
              element.selectedQuantity = val;
            }
          }
        }
      } else {
        if (createInvoicePageController.selectedServices
            .any((element) => element.id == service.id)) {
          if (val <= 0) {
            createInvoicePageController.selectedServices
                .removeWhere((element) => element.id == service.id);
          } else {
            for (var element in createInvoicePageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        } else {
          if (val > 0) {
            createInvoicePageController.selectedServices.add(service);

            for (var element in createInvoicePageController.selectedServices) {
              if (element.id == service.id) {
                element.selectedQuantity = val;
              }
            }
          }
        }
      }
      log('Selected Service List is Here :- ${createInvoicePageController.selectedServices}');
      createInvoicePageController.calculationServiceSubTotal(
          calcFrom: 'Service');
      update();
      createInvoicePageController.update();
    }
  }

  searchService(String searchText, index) {
    try {
      if (searchText.isEmpty) {
        selectedCollection[0].services =
            serviceCollection!.data![index].services;
      } else {
        selectedCollection[0].services = serviceCollection!
            .data![index].services!
            .where((element) =>
                element.title!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH SERVICE ERROR => $e');
    }
  }

  void onLongPresseed(ServiceData service,
      {bool isFromCollection = false, String? collectionID}) {
    Get.bottomSheet(
      CommonActionBottomsheetView(
        service: service,
        page: 'Service',
        isFromCollection: isFromCollection,
        collectionId: collectionID,
      ),
      isScrollControlled: true,
    );
  }

  void openCollectionServiceList(
      List<ServiceData> service, String collectionName, index,
      {String? collectionID}) {
    selectedCollection.clear();
    for (var element in service) {
      for (var services in appController.businessServices) {
        if (element.id == services.id) {
          element.selectedQuantity = services.selectedQuantity;
          update();
        }
      }
    }
    selectedCollection.add(
      ProductCollectionViewModel(services: service, name: collectionName),
    );
    Get.to(() => ServiceCollectionServiceListView(
          index: index,
          collectionID: collectionID,
        ));
  }

  onCollectionLongPressed(ServiceCollectionData collectionData) {
    Get.bottomSheet(
      CommonActionBottomsheetView(
        serviceCollectionData: collectionData,
        page: 'Service Collection',
      ),
    );
  }

  openQuantitySheet({
    required int index,
    required ServiceData service,
  }) {
    Get.bottomSheet(
      ServiceQuantitySheet(
        page: 'Service',
        index: index,
        service: service,
      ),
    );
  }

  saveServiceQuantity(int index, int quantity) {
    serviceList[index].selectedQuantity = quantity;
    if (data == 'Invoice') {
      setInvService();
    } else if (data == 'Estimate') {
      setEstService();
    }
    update();
  }

  setInvService() {
    for (ServiceData service in serviceList) {
      for (ServiceData selectedService
          in createInvoicePageController.selectedServices) {
        if (selectedService.id == service.id) {
          selectedService.selectedQuantity = service.selectedQuantity;
        }
      }
    }
    if (createInvoicePageController.discountController.text.isNotEmpty ||
        createInvoicePageController.flatAmountController.text.isNotEmpty) {
      createInvoicePageController.discountController.clear();
      createInvoicePageController.flatAmountController.clear();
      createInvoicePageController.isAddDiscount = false;
    }
    createInvoicePageController.calculationServiceSubTotal(calcFrom: 'Service');
    createInvoicePageController.update();
  }

  setEstService() {
    for (ServiceData service in serviceList) {
      for (ServiceData selectedService
          in createEstimatePageController.selectedServices) {
        if (selectedService.id == service.id) {
          selectedService.selectedQuantity = service.selectedQuantity;
        }
      }
    }
    if (createEstimatePageController.discountController.text.isNotEmpty ||
        createEstimatePageController.flatAmountController.text.isNotEmpty) {
      createEstimatePageController.discountController.clear();
      createEstimatePageController.flatAmountController.clear();
      createEstimatePageController.isAddDiscount = false;
    }
    createEstimatePageController.calculationServiceSubTotal(
        calcFrom: 'Service');
    createEstimatePageController.update();
  }
}
