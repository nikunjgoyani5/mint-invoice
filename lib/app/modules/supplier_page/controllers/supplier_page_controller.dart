import 'package:permission_handler/permission_handler.dart';
import 'package:intl_phone_field/countries.dart' as cs;
import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/supplier_detail_model.dart';
import '../../../data/models/supplier_model.dart';
import '../../../data/repositories/supplier_repository.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';
import '../../create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
import '../../create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
import '../../create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';
import '../views/create_supplier_page.dart';
import '../views/supplier_action_sheet.dart';
import '../views/supplier_detail_action_sheet.dart';

class SupplierPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final searchController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final gstNumberController = TextEditingController();
  final addressController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();

  final _countryCode = 'IN'.obs;

  String get countryCode => _countryCode.value;

  set countryCode(String value) => _countryCode.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  final _maxMobileLength = 10.obs;

  int get maxMobileLength => _maxMobileLength.value;

  set maxMobileLength(int value) => _maxMobileLength.value = value;

  final _isSearchOpen = false.obs;

  bool get isSearchOpen => _isSearchOpen.value;

  set isSearchOpen(bool value) => _isSearchOpen.value = value;

  final _searchedSupplier = <SupplierData>[].obs;

  List<SupplierData> get searchedSupplier => _searchedSupplier.value;

  set searchedSupplier(List<SupplierData> value) =>
      _searchedSupplier.value = value;

  final _suppliersData = <SupplierData>[].obs;

  List<SupplierData> get suppliersData => _suppliersData.value;

  set suppliersData(List<SupplierData> value) => _suppliersData.value = value;

  final _isAddressShow = false.obs;

  bool get isAddressShow => _isAddressShow.value;

  set isAddressShow(bool value) => _isAddressShow.value = value;

  // final _isSupplierEdited = false.obs;
  // bool get isSupplierEdited => _isSupplierEdited.value;
  // set isSupplierEdited(bool value) => _isSupplierEdited.value = value;

  final _gstNumberIsValid = false.obs;

  bool get gstNumberIsValid => _gstNumberIsValid.value;

  set gstNumberIsValid(bool value) => _gstNumberIsValid.value = value;

  ScrollController scrollController = ScrollController();

  bool _validateGSTNumber(String gstNumber) {
    RegExp regex =
        RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$');
    return regex.hasMatch(gstNumber);
  }

  String? gstValidator(String? value) {
    if (value?.isEmpty == true) {
      gstNumberIsValid = false;
      return 'GST Number cannot be empty';
    } else if (!_validateGSTNumber(value!)) {
      gstNumberIsValid = false;
      return 'Invalid GST Number';
    }
    gstNumberIsValid = true;
    return null;
  }

  final _selectedContactSupplier = Contact().obs;

  Contact get selectedContactSupplier => _selectedContactSupplier.value;

  set selectedContactSupplier(Contact value) =>
      _selectedContactSupplier.value = value;

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('supplier_screen', {});
    countryCode = appController.selectedBusiness?.countryCode ?? 'IN';

    cs.Country? country;
    for (var element in allCountries) {
      if (element.code.toLowerCase() == countryCode.toLowerCase()) {
        country = element;
      }
    }
    phoneCode = country?.dialCode ?? '';

    /*phoneCode = allCountries.firstWhere((c) {
      return c.code.toLowerCase() == countryCode.toLowerCase();
    }).dialCode;*/
    super.onInit();
  }

  fillSupplierDetails() {
    nameController.setText(selectedContactSupplier.displayName);
    if (selectedContactSupplier.phones.isNotEmpty) {
      mobileController.setText(selectedContactSupplier.phones[0].number.trim());
    }
    if (selectedContactSupplier.emails.isNotEmpty) {
      emailController.setText(selectedContactSupplier.emails[0].address);
    }
    update();
  }

  FocusNode searchFocusNode = FocusNode();

  void openSearchField() {
    searchFocusNode.requestFocus();
    isSearchOpen = !isSearchOpen;
    update();
    if (isSearchOpen == false) {
      searchController.clear();
      searchedSupplier = suppliersData;
      update();
    }
  }

  void searchSupplier(String searchText) {
    try {
      List<SupplierData> results = [];
      if (searchText.isEmpty) {
        results = suppliersData;
      } else {
        results = suppliersData
            .where((ele) =>
                ele.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      searchedSupplier = results;
      update();
    } catch (e) {
      log('SEARCH Supplier :: ERROR => $e');
    }
  }

  StreamController<SupplierModel> streamController =
      StreamController<SupplierModel>();

  Stream<SupplierModel> get supplierDataStream => streamController.stream;

  Future<void> getAllSupplier() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await SupplierRepository.getAllBusinessSupplier(
        id: StorageService.getBusinessId(),
      );
      suppliersData = res.data!.suppliers!;
      searchedSupplier = suppliersData;
      searchedSupplier = suppliersData;
      streamController.sink.add(res);
      update();
    } on DioException catch (e) {
      log('GET ALL SUPPLIER :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL SUPPLIER :: ERROR => $e');
    }
  }

  Future<void> createSupplier(ProgressLoader pl) async {
    /*if (nameController.text.isEmpty) {
      showSnackBar(
          title: 'Supplier',
          message: 'Please Enter Supplier Name',
          bgColor: AppColors.red);
    }*/ /*else if (emailController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Email');
    }*/
    /*else if (emailController.text.isNotEmpty &&
        emailController.text.isEmail == false) {
      showSnackBar(
          title: 'Supplier',
          message: 'Please Enter Valid Email',
          bgColor: AppColors.red);*/
    /*}*/ /*else if (mobileController.text.isNotEmpty &&
        mobileController.text.length != country!.example.length) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Valid Mobile Number',
          bgColor: AppColors.red);
    }*/ /* else if (mobileController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Mobile Number');
    }*/ /*else if (gstNumberController.text.isEmpty) {
      Get.snackbar('Client', 'Please GST Number');
    }
    else if (addressController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Street Address');
    } else if (cityController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter City');
    } else if (postalCodeController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Postal Code');
    } else if (stateController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter State');
    } else if (countryController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Country');
    } */
    /*else {*/
    /*if ((gstNumberController.text.isNotEmpty) &&
          (gstNumberController.text.length <= 15) &&
          (gstNumberIsValid == false)) {
        showSnackBar(
          title: 'Client',
          message: 'Enter valid gst number',
          bgColor: AppColors.red,
        );
      } else {*/
    await pl.show();
    Response? response;
    try {
      Map<String, dynamic> supplierData = {
        'business': StorageService.getBusinessId(),
        if (nameController.text.isNotEmpty) 'name': nameController.text,
        if (emailController.text.isNotEmpty) 'email': emailController.text,
        if (mobileController.text.isNotEmpty)
          'mobileNumber': mobileController.text,
        // 'countryCode': countryCode,
        // 'phoneCode': phoneCode,
        if (gstNumberController.text.isNotEmpty)
          'gstNumber': gstNumberController.text,
        if (addressController.text.isNotEmpty ||
            cityController.text.isNotEmpty ||
            stateController.text.isNotEmpty ||
            postalCodeController.text.isNotEmpty ||
            countryController.text.isNotEmpty)
          'address': {
            'street':
                addressController.text.isEmpty ? null : addressController.text,
            'city': cityController.text.isEmpty ? null : cityController.text,
            'state': stateController.text.isEmpty ? null : stateController.text,
            'zip-code': postalCodeController.text.isEmpty
                ? null
                : postalCodeController.text,
            'country':
                countryController.text.isEmpty ? null : countryController.text,
            'geo': {
              'lat': 'null',
              'long': 'null',
            }
          }
      };
      response = await SupplierRepository.createSupplier(data: supplierData);
      await getAllSupplier();
      await appController.getAllSupplierOfCurrentBusiness();
      appController.update();
      await selectSupplier();
      await pl.hide();
      Get.back();
      showSnackBar(title: 'Supplier', message: 'Supplier created successfully');
    } on DioException catch (e) {
      showSnackBar(
          title: 'Business',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
      await pl.hide();
      log('CREATE Supplier :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Supplier :: ERROR => $e');
    }
    // }
    //   }
  }

  String? page;

  /// SUPPLIER SELECT IMMEDIATELY AFTER CREATE IN ALL PURCHASE MODULE
  selectSupplier() {
    try {
      if (page == 'PurchaseOrder') {
        CreatePurchaseRecordPageController purchaseOrderController = Get.find();
        purchaseOrderController.selectedsupplierId =
            appController.businessSupplier.last.id;
        purchaseOrderController.supplierNameController.text =
            appController.businessSupplier.last.name ?? '';
        purchaseOrderController.issupplierSelected = true;
        purchaseOrderController.update();
        Get.back();
      } else if (page == 'PurchaseReturn') {
        CreatePurchaseReturnPageController purchaseReturnController =
            Get.find();
        purchaseReturnController.selectedSupplierId =
            appController.businessSupplier.last.id;
        purchaseReturnController.supplierNameController.text =
            appController.businessSupplier.last.name ?? '';
        purchaseReturnController.isSupplierSelected = true;
        purchaseReturnController.update();
        Get.back();
      } else if (page == 'PurchaseList') {
        CreatePurchaseListPageController purchaseListController =
            CreatePurchaseListPageController();
        purchaseListController.selectedSupplierId =
            appController.businessSupplier.last.id;
        purchaseListController.supplierNameController.text =
            appController.businessSupplier.last.name ?? '';
        purchaseListController.isSupplierSelected = true;
        purchaseListController.update();
        Get.back();
      }
    } catch (e) {
      log('SELECT SUPPLIER == ERROR == $e');
    }
  }

  Future<void> updateSupplier(String id, ProgressLoader pl) async {
    if (nameController.text.isEmpty) {
      showSnackBar(
          title: 'Supplier',
          message: 'Please Enter Client Name',
          bgColor: AppColors.red);
    }
    /*else if (emailController.text.isEmpty) {
      Get.snackbar('Supplier', 'Please Enter Email');
    }*/
    else if (emailController.text.isNotEmpty &&
        emailController.text.isEmail == false) {
      showSnackBar(
          title: 'Supplier',
          message: 'Please Enter Valid Email',
          bgColor: AppColors.red);
    }
    /*else if (mobileController.text.isNotEmpty &&
        mobileController.text.length != country!.example.length) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Valid Mobile Number',
          bgColor: AppColors.red);
    }*/
    else {
      if ((gstNumberController.text.isNotEmpty) &&
          (gstNumberController.text.length <= 15) &&
          (gstNumberIsValid == false)) {
        showSnackBar(
          title: 'Client',
          message: 'Enter valid gst number',
          bgColor: AppColors.red,
        );
      } else {
        await pl.show();
        try {
          Map<String, dynamic> supplierData = {
            'business': StorageService.getBusinessId(),
            if (nameController.text.isNotEmpty) 'name': nameController.text,
            if (emailController.text.isNotEmpty) 'email': emailController.text,
            if (mobileController.text.isNotEmpty)
              'mobileNumber': mobileController.text,
            'countryCode': countryCode,
            'phoneCode': phoneCode,
            if (gstNumberController.text.isNotEmpty)
              'gstNumber': gstNumberController.text,
            if (addressController.text.isNotEmpty ||
                cityController.text.isNotEmpty ||
                stateController.text.isNotEmpty ||
                postalCodeController.text.isNotEmpty ||
                countryController.text.isNotEmpty)
              'address': {
                'street': addressController.text.isEmpty
                    ? null
                    : addressController.text,
                'city':
                    cityController.text.isEmpty ? null : cityController.text,
                'state':
                    stateController.text.isEmpty ? null : stateController.text,
                'zip-code': postalCodeController.text.isEmpty
                    ? null
                    : postalCodeController.text,
                'country': countryController.text.isEmpty
                    ? null
                    : countryController.text,
                'geo': {
                  'lat': 'null',
                  'long': 'null',
                }
              }
          };
          await SupplierRepository.updateSupplier(
              supplierId: id, data: supplierData);
          await getAllSupplier();
          await appController.getAllSupplierOfCurrentBusiness();
          await pl.hide();
          Get.back();
          showSnackBar(
              title: 'Supplier', message: 'Supplier updated successfully');
        } on DioException catch (e) {
          pl.hide();
          log('UPDATE Supplier :: DIO EXCEPTION => $e');
        } catch (e) {
          pl.hide();
          log('UPDATE Supplier :: ERROR => $e');
        }
      }
    }
  }

  Future<void> deleteSupplier(String supplierId, ProgressLoader pl) async {
    await pl.show();
    try {
      await SupplierRepository.deleteSupplier(supplierId: supplierId);
      await getAllSupplier();
      await pl.hide();
      appController.showToast('Supplier deleted successfully');
      // showSnackBar(
      //     title: 'Supplier',
      //     message: 'Supplier created successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE Supplier :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('DELETE Supplier :: ERROR $e');
    }
  }

  openActionSheet(SupplierData supplierData, ProgressLoader pl) {
    Get.bottomSheet(
      SupplierActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(
            () => CreateSupplierPageView(
              argData: supplierData,
              fromAdd: false,
            ),
          );
        },
        onDelete: () async {
          Get.back();
          deleteSupplierWarningSheet(supplierData.id!, pl);
        },
      ),
      isScrollControlled: true,
    );
  }

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  bool isPermissionRequestRunning = false; // Prevent multiple requests

  Future<void> fetchLocation() async {
    if (isPermissionRequestRunning) return; // Stop if already requesting

    isPermissionRequestRunning = true;

    try {
      // Request both location permissions at the same time
      Map<Permission, PermissionStatus> statuses = await [
        Permission.location,
        Permission.locationAlways,
      ].request();

      // Check if at least one permission is granted
      if (statuses[Permission.location]!.isGranted ||
          statuses[Permission.locationAlways]!.isGranted) {
        // Ensure GPS is enabled
        if (await Geolocator.isLocationServiceEnabled()) {
          Get.dialog(const Center(child: CircularProgressIndicator()),
              barrierDismissible: false);

          // Fetch current position
          position = await LocationService.getCurrentPosition();
          await LocationService.decodeLocation();

          Get.back(); // Close the dialog

          // Update UI with fetched location data
          countryController.text = LocationService.placemark?.country ?? '';
          stateController.text =
              LocationService.placemark?.administrativeArea ?? '';
          cityController.text = LocationService.placemark?.locality ?? '';
          postalCodeController.text =
              LocationService.placemark?.postalCode ?? '';
          addressController.text = [
            LocationService.placemark?.name ?? '',
            LocationService.placemark?.street ?? '',
            LocationService.placemark?.thoroughfare ?? ''
          ].where((element) => element.isNotEmpty).join(', ');

          update(); // Update UI
          log('Latitude: ${position?.latitude}, Longitude: ${position?.longitude}');
        } else {
          await Geolocator.openLocationSettings(); // Ask user to enable GPS
          log('GPS is turned off. Please enable it.');
        }
      } else {
        log('Location permissions denied.');
      }
    } catch (e) {
      log('Error fetching location: $e');
    } finally {
      isPermissionRequestRunning = false; // Reset flag
    }
  }

  deleteSupplierWarningSheet(String id, ProgressLoader pl) {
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
          deleteSupplier(id, pl);
        },
      ),
      isScrollControlled: true,
    );
  }

  openSupplierDetailActionSheet(Purchase purchase) {
    Get.bottomSheet(
      SupplierDetailActionSheet(purchase: purchase),
      isScrollControlled: true,
    );
  }

  SupplierDetailModel? supplierDetail;

  getSupplierDetail({required String id}) async {
    try {
      final res = await SupplierRepository.getSupplierDetail(supplierId: id);
      supplierDetail = res;
      update();
    } on DioException catch (e) {
      log('GET Supplier DETAIL :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET Supplier DETAIL :: ERROR => $e');
    }
  }

  void setAllSupplierData(SupplierData supplierData) {
    try {
      nameController.text = supplierData.name ?? '';
      emailController.text = supplierData.email ?? '';
      mobileController.text = supplierData.mobileNumber ?? '';
      addressController.text = supplierData.address?.street ?? '';
      cityController.text = supplierData.address?.city ?? '';
      postalCodeController.text = supplierData.address?.zipCode ?? '';
      stateController.text = supplierData.address?.state ?? '';
      countryController.text = supplierData.address?.country ?? '';
      gstNumberController.text = supplierData.gstNumber ?? '';
      countryCode = supplierData.countryCode ?? 'IN';
      gstValidator(gstNumberController.text);
    } catch (e) {
      log('SET ALL Supplier DATA :: ERROR => $e');
    }
  }

  clearValues() {
    nameController.clear();
    emailController.clear();
    mobileController.clear();
    addressController.clear();
    cityController.clear();
    postalCodeController.clear();
    stateController.clear();
    countryController.clear();
    gstNumberController.clear();
    countryCode = appController.selectedBusiness?.countryCode ?? 'IN';

    cs.Country? country;
    for (var element in allCountries) {
      if (element.code.toLowerCase() ==
          (appController.selectedBusiness?.countryCode ?? 'IN').toLowerCase()) {
        country = element;
      }
    }
    phoneCode = country?.dialCode ?? '';

    /* phoneCode = allCountries.firstWhere((c) {
      return c.code.toLowerCase() ==
          (appController.selectedBusiness?.countryCode ?? 'IN').toLowerCase();
    }).dialCode;*/
  }

  String? validator(String? val, String type) {
    if (type != 'Email' && type != 'Phone Number' && type != 'GST Number') {
      if (val!.isEmpty) {
        return '$type is Required';
      }
    } else {
      if (type == 'Email') {
        if (val!.isNotEmpty && val.isEmail == false) {
          return 'Enter valid email';
        }
      } else if (type == 'Phone Number') {
        if (val!.isNotEmpty &&
            mobileController.text.length != maxMobileLength) {
          return 'Enter valid mobile number';
        }
      } else {
        if (val!.isNotEmpty &&
            gstNumberController.text.length <= 15 &&
            gstNumberIsValid == false) {
          return 'Enter valid GST number';
        }
      }
    }
    return null;
  }
}
