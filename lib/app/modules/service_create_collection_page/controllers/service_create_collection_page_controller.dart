import '../../../../exports.dart';
import '../../../data/models/all_service_response_model.dart';
import '../../../data/models/request/service_collection_response_model.dart';
import '../../../data/repositories/service_collection_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';
import '../../service_list_page/controllers/service_list_page_controller.dart';
import '../views/service_selection_page_view.dart';

class ServiceCreateCollectionPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final photoEditingController = TextEditingController();
  final collectionNameController = TextEditingController();
  final serviceListController = TextEditingController();
  final searchController = TextEditingController();

  FocusNode collectionNameFocusNode = FocusNode();

  ScrollController scrollController = ScrollController();

  final _choosenPhotoPath = Rx<String?>(null);

  String? get choosenPhotoPath => _choosenPhotoPath.value;

  set choosenPhotoPath(String? value) => _choosenPhotoPath.value = value;

  final _tileTypeMenuSelected = false.obs;

  bool get tileTypeMenuSelected => _tileTypeMenuSelected.value;

  set tileTypeMenuSelected(bool value) => _tileTypeMenuSelected.value = value;

  final _selectedServiceList = <ServiceData>[].obs;

  List<ServiceData> get selectedServiceList => _selectedServiceList.value;

  set selectedServiceList(List<ServiceData> value) =>
      _selectedServiceList.value = value;

  // final _serviceSelected = false.obs;
  // bool get serviceSelected => _serviceSelected.value;
  // set serviceSelected(bool value) => _serviceSelected.value = value;

  final _collectionName = ''.obs;

  get collectionName => _collectionName.value;

  set collectionName(value) => _collectionName.value = value;

  void addPhoto() async {
    choosenPhotoPath = await FileService.pickFileBottomsheet();
    if (choosenPhotoPath != null) {
      photoEditingController.text = choosenPhotoPath ?? '';
    }
  }

  void addProduct() {
    Get.to(() => const ServiceSelectionPageView());
  }

  void menuTypeChanged() {
    tileTypeMenuSelected = !tileTypeMenuSelected;
  }

  void onPressedServiceListBack() {
    for (var element in appController.businessServices) {
      if (element.isSelected == true) {
        element.isSelected = false;
      }
    }
    Get.back();
  }

  void onAddService() {
    selectedServiceList.clear();
    for (ServiceData service in appController.businessServices) {
      if (service.isSelected == true) {
        selectedServiceList.add(service);
      }
    }
    for (ServiceData element in appController.businessServices) {
      element.isSelected = false;
    }
    serviceListController.text =
        'Service${selectedServiceList.length == 1 ? '' : 's'} (${selectedServiceList.length})';
    Get.back();
    update();
  }

  setAddedProducts() {
    log('$selectedServiceList');
    if (selectedServiceList.isEmpty) {
      addProduct();
    } else {
      for (var service in appController.businessServices) {
        for (var selectedservice in selectedServiceList) {
          if (selectedservice.id == service.id) {
            service.isSelected = true;
          }
        }
      }
    }
    addProduct();
  }

  void removeSelectedProduct(int index) {
    selectedServiceList.removeAt(index);
    if (selectedServiceList.isNotEmpty) {
      serviceListController.text =
          'Service${selectedServiceList.length == 1 ? '' : 's'} (${selectedServiceList.length})';
    } else {
      serviceListController.clear();
    }
    update();
  }

  void onChangedCollectionName(String val) {
    collectionName = val;
    update();
  }

  void onChangedTick(ServiceData service, bool val) {
    service.isSelected = val;
    update();
  }

  ServiceListPageController serviceListPageController = Get.find();

  void createCollection(ProgressLoader pl) async {
    /*if (collectionNameController.text.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Enter Collection Name',
        bgColor: AppColors.red,
      );
    } else if (selectedServiceList.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Select Service',
        bgColor: AppColors.red,
      );
    } else {*/
    await pl.show();
    try {
      Map<String, dynamic> data = {
        if (photoEditingController.text.isNotEmpty)
          'thumbnail':
              await MultipartFile.fromFile(photoEditingController.text),
        'business': StorageService.getBusinessId(),
        'name': collectionNameController.text,
        'services':
            selectedServiceList.map((e) => '"${e.id}"').toList().toString(),
      };
      await ServiceCollectionRepository.createCollectionOfService(data: data);
      await serviceListPageController.getAllCollectionOfService();
      await pl.hide();
      Get.back();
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
      log('CREATE COLLECTION ==  ERROR == $e');
    }
  }

  // }

  void updateCollection(ProgressLoader pl) async {
    /*  if (collectionNameController.text.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Enter Collection Name',
        bgColor: AppColors.red,
      );
    } else if (selectedServiceList.isEmpty) {
      showSnackBar(
        title: 'Collection',
        message: 'Please Select Service',
        bgColor: AppColors.red,
      );
    } else {*/
    await pl.show();
    try {
      Map<String, dynamic> data = {
        if (photoEditingController.text.isNotEmpty)
          if (photoEditingController.text.startsWith('http') == false)
            'thumbnail':
                await MultipartFile.fromFile(photoEditingController.text),
        'business': StorageService.getBusinessId(),
        'name': collectionNameController.text,
        'services':
            selectedServiceList.map((e) => '"${e.id}"').toList().toString(),
      };
      await ServiceCollectionRepository.updateCollectionOfService(
        collectionID: collectionData!.id!,
        data: data,
      );
      await serviceListPageController.getAllCollectionOfService();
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
      log('UPDATE COLLECTION == ERROR == $e');
    }
  }

  // }

  List<ServiceData> serviceList = appController.businessServices;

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

  ServiceCollectionData? collectionData = Get.arguments;

  setCollectionData() {
    photoEditingController.text = collectionData?.thumbnail ?? '';
    collectionName = collectionData?.name ?? '';
    collectionNameController.text = collectionName ?? '';
    selectedServiceList = collectionData?.services ?? [];
    if (selectedServiceList.isNotEmpty) {
      serviceListController.text =
          'Service${selectedServiceList.length == 1 ? '' : 's'} (${selectedServiceList.length})';
    }
    update();
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('service_create_collection_screen', {});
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
      if (type == 'Service List') {
        if (selectedServiceList.isEmpty) {
          return 'Service is Required';
        }
      }
      return '$type is Required';
    }
    return null;
  }
}
