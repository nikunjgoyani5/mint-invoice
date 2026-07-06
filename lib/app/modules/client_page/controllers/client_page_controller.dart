import '../../../utils/firebase_events.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl_phone_field/countries.dart' as cs;
import '../../../../main.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/ledger_data_model.dart';
import '../../../data/repositories/clients_repository.dart';
import '../../../data/models/client_detail_model.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../views/client_action_sheet.dart';
import '../views/create_client_page.dart';
import '../../../../exports.dart';

class ClientPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  // final phNoController = TextEditingController();
  // final faxNumberController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final gstNumberController = TextEditingController();
  final stateController = TextEditingController();
  final postalCodeController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();
  final searchController = TextEditingController();
  final amountToBePainController = TextEditingController();
  final recordNoteController = TextEditingController();
  final expenseDateController =
      TextEditingController(text: DateFormat('yMMMMd').format(DateTime.now()));

  List invoiceList = [];

  String selectedPaymentType = 'Cash';

  final List<String> paymentOptions = [
    'UPI',
    'Cash',
    'Card',
    'Net Banking',
    'Cheque',
    'EMI'
  ];

  // final _selectedTab = 0.obs;
  //
  // int get selectedTab => _selectedTab.value;
  //
  // set selectedTab(int value) => _selectedTab.value = value;

  String? selectedInvoiceId;
  String? selectedInvoiceName;

  Country? country;

  final _countryCode = 'IN'.obs;

  String get countryCode => _countryCode.value;

  set countryCode(String value) => _countryCode.value = value;

  final _phoneCode = '91'.obs;

  String get phoneCode => _phoneCode.value;

  set phoneCode(String value) => _phoneCode.value = value;

  final _maxMobileLength = 10.obs;

  int get maxMobileLength => _maxMobileLength.value;

  set maxMobileLength(int value) => _maxMobileLength.value = value;

  final _gstNumberIsValid = false.obs;

  bool get gstNumberIsValid => _gstNumberIsValid.value;

  set gstNumberIsValid(bool value) => _gstNumberIsValid.value = value;

  final _clientsData = <BusinessClient>[].obs;

  List<BusinessClient> get clientsData => _clientsData.value;

  set clientsData(List<BusinessClient> value) => _clientsData.value = value;

  final _searchedClient = <BusinessClient>[].obs;

  List<BusinessClient> get searchedClient => _searchedClient.value;

  set searchedClient(List<BusinessClient> value) =>
      _searchedClient.value = value;

  final _selectedType = 0.obs;

  int get selectedType => _selectedType.value;

  set selectedType(int value) => _selectedType.value = value;

  final _isAddressShow = false.obs;

  bool get isAddressShow => _isAddressShow.value;

  set isAddressShow(bool value) => _isAddressShow.value = value;

  final _overViewTypes = <String>[
    'Invoice',
    'Estimate',
    'Delivery Note',
  ].obs;

  List<String> get overViewTypes => _overViewTypes.value;

  set overViewTypes(List<String> value) => _overViewTypes.value = value;

  final _isSearchOpen = false.obs;

  bool get isSearchOpen => _isSearchOpen.value;

  set isSearchOpen(bool value) => _isSearchOpen.value = value;

  FocusNode searchFocusNode = FocusNode();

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

  void onTypeChanged(int value) {
    selectedType = value;
    update();
  }

  void openSearchField() {
    searchFocusNode.requestFocus();
    isSearchOpen = !isSearchOpen;
    update();
    if (isSearchOpen == false) {
      searchController.clear();
      searchedClient = clientsData;
      update();
    }
  }

  final _paymentDate = DateTime.now().obs;

  DateTime? get paymentDate => _paymentDate.value;

  set paymentDate(DateTime? value) => _paymentDate.value = value!;

  pickExpenseDate() async {
    DateTime? pickedDate = paymentDate ?? DateTime.now();
    pickedDate = await pickDate(initialDate: paymentDate ?? DateTime.now());
    if (pickedDate != null) {
      paymentDate = pickedDate;
      expenseDateController.text = DateFormat('yMMMMd').format(paymentDate!);
    }
    /* else {
      expenseDateController.text = DateFormat('yMMMMd').format(DateTime.now());
    }*/
    update();
  }

  Future<DateTime?> pickDate({DateTime? initialDate}) async {
    return await showDatePicker(
      context: Get.context!,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(3650.days),
    );
  }

  searchClient(String searchText) {
    try {
      List<BusinessClient> results = [];
      if (searchText.isEmpty) {
        results = clientsData;
      } else {
        results = clientsData
            .where((ele) =>
                ele.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      searchedClient = results;
      update();
    } catch (e) {
      log('SEARCH CLIENT :: ERROR => $e');
    }
  }

  final _selectedContactClient = Contact().obs;

  Contact get selectedContactClient => _selectedContactClient.value;

  set selectedContactClient(Contact value) =>
      _selectedContactClient.value = value;

  fillClientDetails() {
    nameController.setText(selectedContactClient.displayName);
    if (selectedContactClient.phones.isNotEmpty) {
      mobileController.setText(selectedContactClient.phones[0].number.trim());
    }
    if (selectedContactClient.emails.isNotEmpty) {
      emailController.setText(selectedContactClient.emails[0].address);
    }
    update();
  }

  List<Contact> contactsList = [];

  List<ClientRequestModel> finalContactList = [];
  List<ClientRequestModel> selectedFinalContactList = [];

  StreamController<AllClientsOfBusinessDTO> streamController =
      StreamController<AllClientsOfBusinessDTO>();

  Stream<AllClientsOfBusinessDTO> get clientDataStream =>
      streamController.stream;

  bool isAllSelected = false;

  void selectAllClients() {
    if (isAllSelected) {
      selectedFinalContactList.clear();
      selectedFinalContactList.addAll(finalContactList);
    } else {
      selectedFinalContactList.clear();
    }
    update();
  }

  getAllClients() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      AllClientsOfBusinessDTO? res =
          await ClientsRepository.getAllClientsOfBusiness(
        id: StorageService.getBusinessId(),
      );
      clientsData = res!.data!;
      searchedClient = clientsData;
      searchedClient = clientsData;
      streamController.sink.add(res);
      update();
    } on DioException catch (e) {
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL CLIENTS :: ERROR => $e');
    }
  }

  LedgerList? ledgerList;
  bool isLedgerLoading = false;

  getLedgerData() async {
    isLedgerLoading = true;
    update();
    try {
      LedgerList? res = await ClientsRepository.getLedgers(
          clientId: clientDetail?.data?.client?.id ?? '');
      ledgerList = res;
      isLedgerLoading = false;
      update();
    } on DioException catch (e) {
      isLedgerLoading = false;
      update();
      log('GET LEDGER DATA == DIO EXCEPTION == $e');
    } catch (e) {
      isLedgerLoading = false;
      update();
      log('GET LEDGER DATA == ERROR == $e');
    }
  }

  ClientDetailModel? clientDetail;

  getClientDetail({required String id}) async {
    // try {
    ClientDetailModel? res =
        await ClientsRepository.getClientDetails(clientId: id);
    clientDetail = res;
    update();
    await getLedgerData();
    // } on DioException catch (e) {
    //   log('GET CLIENT DETAIL :: DIO EXCEPTION => $e');
    // } catch (e) {
    //   log('GET CLIENT DETAIL :: ERROR => $e');
    // }
  }

  createClient(ProgressLoader pl) async {
    if (nameController.text.isEmpty) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Client Name',
          bgColor: AppColors.red);
    } else if (emailController.text.isNotEmpty &&
        !emailController.text.isEmail) {
      showSnackBar(
          title: 'Client',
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
          ClientRequestModel client = ClientRequestModel(
            business: appController.selectedBusiness?.id,
            name: nameController.text,
            email:
                emailController.text.isNotEmpty ? emailController.text : null,
            mobileNumber:
                mobileController.text.isNotEmpty ? mobileController.text : null,
            gstNumber: gstNumberController.text.isNotEmpty
                ? gstNumberController.text
                : null,
            // countryCode: countryCode,
            // countryCode: countryCode,
            // phoneCode: phoneCode,
            address: ClienttAddress(
              street: addressController.text.isNotEmpty
                  ? addressController.text
                  : null,
              city: cityController.text.isNotEmpty ? cityController.text : null,
              state:
                  stateController.text.isNotEmpty ? stateController.text : null,
              postalCode: postalCodeController.text.isNotEmpty
                  ? postalCodeController.text
                  : null,
              country: countryController.text.isNotEmpty
                  ? countryController.text
                  : null,
              geo: null,
              // geo: Geo(
              //   lat: 'null',
              //   long: 'null',
              // ),
            ),
          );

          await ClientsRepository.createClient(
              clientList: [client],
              businessId: appController.selectedBusiness?.id ?? '');
          await getAllClients();
          await pl.hide();
          Get.back();
          showSnackBar(title: 'Client', message: 'Client created successfully');
        } on DioException catch (e) {
          await pl.hide();
          showSnackBar(
            title: 'Client',
            message: e.response?.data['message'] ?? 'Something went wrong.',
            bgColor: AppColors.red,
          );
          log('CREATE CLIENT :: DIO EXCEPTION => $e');
        } catch (e) {
          await pl.hide();
          log('CREATE CLIENT :: ERROR => $e');
        }
      }
    }
  }

  Future createBulkClient(ProgressLoader pl) async {
    await pl.show();
    try {
      await ClientsRepository.createClient(
          clientList: selectedFinalContactList,
          businessId: appController.selectedBusiness?.id ?? '');
      await getAllClients();
      await pl.hide();
      Get.back();
      showSnackBar(title: 'Client', message: 'Clients created successfully');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
          title: 'Client',
          message: e.response?.data['message'] ?? 'Something went wrong.');
      log('CREATE CLIENT :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE CLIENT :: ERROR => $e');
    }
  }

  void redirectToWhatsApp(String phoneNumber, String message) async {
    var whatsappUrl =
        'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}';
    if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
      await launchUrl(Uri.parse(whatsappUrl));
    } else {
      log('Could not launch $whatsappUrl');
    }
  }

  void redirectToCall(String phoneNumber) async {
    var phoneUrl = 'tel:$phoneNumber';
    if (await canLaunchUrl(Uri.parse(phoneUrl))) {
      await launchUrl(Uri.parse(phoneUrl));
    } else {
      log('Could not launch $phoneUrl');
    }
  }

  void redirectToEmail(String emailAddress, String subject) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: emailAddress,
      queryParameters: {
        'subject': subject,
      },
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      log('Could not launch $emailLaunchUri');
    }
  }

  void shareText(String text) {
    Share.share(text);
  }

  setAllClientData(BusinessClient client) {
    try {
      nameController.text = client.name ?? '';
      emailController.text = client.email ?? '';
      // phNoController.text = client.mobileNumber!;
      // faxNumberController.text = '';
      mobileController.text = client.mobileNumber ?? '';
      addressController.text = client.address?.street ?? '';
      stateController.text = client.address?.state ?? '';
      postalCodeController.text = client.address?.postalCode ?? '';
      cityController.text = client.address?.city ?? '';
      countryController.text = client.address?.country ?? '';
      gstNumberController.text = client.gstNumber ?? '';
      countryCode = client.countryCode ?? 'IN';
      phoneCode = client.phoneCode ?? '91';
      gstValidator(gstNumberController.text);
    } catch (e) {
      log('SET ALL CLIENT DATA :: ERROR => $e');
    }
  }

  updateClient(String id, ProgressLoader pl, {required isFromDetail}) async {
    if (nameController.text.isEmpty) {
      showSnackBar(
          title: 'Client',
          message: 'Please Enter Client Name',
          bgColor: AppColors.red);
    } else if (emailController.text.isNotEmpty &&
        emailController.text.isEmail == false) {
      showSnackBar(
        title: 'Client',
        message: 'Please Enter Valid Email',
        bgColor: AppColors.red,
      );
    } else {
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
          Map<String, dynamic> clientData = {
            'business': appController.selectedBusiness?.id,
            'name': nameController.text,
            'email': emailController.text,
            'mobileNumber': mobileController.text,
            // 'countryCode': countryCode,
            'phoneCode': phoneCode,
            if (gstNumberController.text.isNotEmpty)
              'gstNumber': gstNumberController.text,
            'address': {
              'street': addressController.text,
              'city': cityController.text,
              'state': stateController.text,
              'postalCode': postalCodeController.text,
              'country': countryController.text,
              'geo': {
                'lat': 'null',
                'long': 'null',
              }
            }
          };
          await ClientsRepository.updateClient(clientId: id, data: clientData);
          await getAllClients();
          await pl.hide();
          Get.back();
          if (isFromDetail == true) {
            // await getClientDetail(id: id);
            Get.back();
          }
          showSnackBar(
            title: 'Clients',
            message: 'Client updated successfully',
          );
        } on DioException catch (e) {
          await pl.hide();
          log('UPDATE CLIENT :: DIO EXCEPTION => ${e.response}');
        } catch (e) {
          await pl.hide();
          log('UPDATE CLIENT :: ERROR => $e');
        }
      }
    }
  }

  deleteClient(String clientId, ProgressLoader pl,
      {bool isFromDetails = false}) async {
    await pl.show();
    try {
      await ClientsRepository.deleteClient(clientId: clientId);
      await getAllClients();
      await pl.hide();
      appController.showToast('Client deleted successfully');
      if (isFromDetails == true) {
        Get.back();
      }
      // showSnackBar(
      //   title: 'Clients',
      //   message: 'Client deleted successfully', );
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE CLIENT == DIO EXCEPTION == $e');
    } catch (e) {
      await pl.hide();
      log('DELETE CLIENT == ERROR == $e');
    }
  }

  openActionSheet(BusinessClient client, ProgressLoader pl) {
    Get.bottomSheet(
      ClientActionBottomSheet(
        onEdit: () {
          Get.back();
          Get.to(() => CreateClientPageView(argData: client));
        },
        onDelete: () async {
          Get.back();
          deleteClientWarningSheet(client.id!, pl);
        },
      ),
      isScrollControlled: true,
    );
  }

  final _position = Rx<Position?>(null);

  Position? get position => _position.value;

  set position(Position? value) => _position.value = value;

  fetchLocation(ProgressLoader pl) async {
    appController.closeKeyboard();
    await pl.show();
    try {
      PermissionStatus status = await checkLocationPermission();
      log('LOCATION PERMISSION ##### $status');
      if (status.isGranted) {
        await getCurrentLocation();
        await pl.hide();
      } else if (status.isPermanentlyDenied) {
        await pl.hide();
        showPermissionAlert(
          title: 'Location  permission',
          message:
              'To use this functionality, Can you allow us the location permission on this device?',
          iconName: Assets.icons.icLocationPermission.svg(),
        );
      } else {
        PermissionStatus pStatus = await checkLocationPermission();
        if (pStatus.isGranted) {
          await getCurrentLocation();
          await pl.hide();
        } else {
          await pl.hide();
        }
      }
    } catch (e) {
      await pl.hide();
      log('FETCH LOCATION == ERROR == $e');
    }
  }

  Future<PermissionStatus> checkLocationPermission() async {
    PermissionStatus status = await Permission.location.request();
    return status;
  }

  getCurrentLocation() async {
    if (await Geolocator.isLocationServiceEnabled()) {
      position = await LocationService.getCurrentPosition();
      await LocationService.decodeLocation();
      countryController.text = LocationService.placemark?.country ?? '';
      stateController.text =
          LocationService.placemark?.administrativeArea ?? '';
      cityController.text = LocationService.placemark?.locality ?? '';
      postalCodeController.text = LocationService.placemark?.postalCode ?? '';
      addressController.text = [
        LocationService.placemark?.name ?? '',
        LocationService.placemark?.street ?? '',
        LocationService.placemark?.thoroughfare ?? ''
      ].join(', ');
    } else {
      await Geolocator.openLocationSettings();
    }
  }

  deleteClientWarningSheet(String id, ProgressLoader pl) {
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
          await deleteClient(id, pl);
        },
      ),
    );
  }

  clearValues() {
    nameController.clear();
    emailController.clear();
    // phNoController.clear();
    // faxNumberController.clear();
    mobileController.clear();
    addressController.clear();
    stateController.clear();
    postalCodeController.clear();
    cityController.clear();
    gstNumberController.clear();
    countryController.clear();

    cs.Country? country;
    for (var element in allCountries) {
      if (element.code.toLowerCase() ==
          (appController.selectedBusiness?.countryCode ?? 'IN').toLowerCase()) {
        country = element;
      }
    }
    phoneCode = country?.dialCode ?? '';
    /*phoneCode = allCountries.firstWhere((c) {
      return c.code.toLowerCase() ==
          (appController.selectedBusiness?.countryCode ?? 'IN').toLowerCase();
    }).dialCode;*/
    countryCode = appController.selectedBusiness?.countryCode ?? 'IN';
    gstNumberIsValid = false;
  }

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('client_screen', {});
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
    await getAllClients();
    super.onInit();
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

  onSubmitPressed(String type) async {
    if (type == 'Pay Out') {
      /// ACTION FOR PAY OUT
      await createPayOut();
    } else {
      /// ACTION FOR PAY IN
      await createPayIn();
    }
  }

  createPayOut() async {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
    await pl.show();
    try {
      double amount = double.parse(amountToBePainController.text);
      Map<String, dynamic> data = {
        'client': clientDetail?.data?.client?.id,
        'amount': amount,
        'paymentType': selectedPaymentType,
        'note': recordNoteController.text,
        'paymentDate': paymentDate.toString(),
      };
      Response? res = await ClientsRepository.createPayOut(data: data);
      await pl.hide();
      clearRecordPaymentScreenData();
      Get.back();
      showSnackBar(
        title: 'Record Payment',
        message: res?.data['message'] ?? 'Saved Successfully',
      );
      await getClientDetail(id: clientDetail?.data?.client?.id ?? '');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PAY OUT == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Record Payment',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE PAY OUT == ERROR == $e');
    }
  }

  createPayIn() async {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: false);
    await pl.show();
    try {
      double amount = double.parse(amountToBePainController.text);
      Map<String, dynamic> data = {
        'client': clientDetail?.data?.client?.id,
        'amount': amount,
        'paymentDate': paymentDate.toString(),
        'paymentType': selectedPaymentType,
        'note': recordNoteController.text,
        if (selectedInvoiceId != null && selectedInvoiceId!.isNotEmpty)
          'invoice': selectedInvoiceId
      };
      Response? res = await ClientsRepository.createPayIn(data: data);
      await pl.hide();
      clearRecordPaymentScreenData();
      Get.back();
      showSnackBar(
        title: 'Record Payment',
        message: res?.data['message'] ?? 'Saved Successfully',
      );
      await getClientDetail(id: clientDetail?.data?.client?.id ?? '');
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE PAY IN == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Record Payment',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('CREATE PAY IN == ERROR == $e');
    }
  }

  clearRecordPaymentScreenData() {
    paymentDate = DateTime.now();
    expenseDateController.text = DateFormat('yMMMMd').format(paymentDate!);
    amountToBePainController.clear();
    selectedPaymentType = 'Cash';
    recordNoteController.clear();
    selectedInvoiceId = null;
    selectedInvoiceName = null;
    update();
  }
}
