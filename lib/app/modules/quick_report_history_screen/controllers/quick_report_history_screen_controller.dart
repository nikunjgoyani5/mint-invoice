// import 'package:flutter_blue/flutter_blue.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../exports.dart';
import '../../../data/models/quick_bill_history_model.dart';
import '../../../data/models/quick_bill_model.dart';
import '../../../data/repositories/quick_bill_repository.dart';
import '../../home_page/views/home_page_view.dart';

class QuickReportHistoryScreenController extends GetxController {
  ScrollController scrollController = ScrollController();
  int page = 0;
  bool isLoading = false;
  QuickBillHistoryModel? quickBillHistoryModel;
  List<QuickBillData> orderHistoryList = [];
  String selectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  final _isPaginationLoading = false.obs;
  bool get isPaginationLoading => _isPaginationLoading.value;
  set isPaginationLoading(bool value) => _isPaginationLoading.value = value;

  void paginationData(bool isPagination) async {
    isPaginationLoading = true;
    page++;
    update();
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await QuickBillRepository.getQuickBillHistoryList(
          businessId: StorageService.getBusinessId(),
          date: selectedDate,
          page: page.toString());
      quickBillHistoryModel = res;
      if (isPagination) {
        orderHistoryList.addAll(res.data!);
      } else {
        orderHistoryList = res.data ?? [];
      }
      update();
      isPaginationLoading = false;
    } catch (e) {
      isPaginationLoading = false;
      log(e.toString());
    }
    isPaginationLoading = false;
    update();
  }

  paginationFunc() {
    if (quickBillHistoryModel != null &&
        page <= quickBillHistoryModel!.pagination!.totalPages!) {
      if (scrollController.position.atEdge) {
        paginationData(true);
      }
    }
  }

  void showCalender() {
    Get.bottomSheet(
      const DashboardCalenderView(
        isQuickReport: true,
      ),
      isScrollControlled: true,
    );
  }

  // BluetoothState? bluetoothState;
  // FlutterBlue flutterBlue = FlutterBlue.instance;
  bool isBluetoothOn = false;
  BluetoothAdapterState? adapterState;
  Future<void> checkBluetoothStatus() async {
    // bluetoothState = await flutterBlue.state.first;
    // isBluetoothOn = bluetoothState == BluetoothState.on;
    // update();
    // if (!isBluetoothOn) {
    //   showBluetoothOffAlert();
    // }
    try {
      FlutterBluePlus.adapterState.listen((state) {
        adapterState = state;
        isBluetoothOn = adapterState == BluetoothAdapterState.on;
        update();
      });
      if (!isBluetoothOn) {
        if (Platform.isAndroid) {
          await FlutterBluePlus.turnOn();
        }
      }
    } on FlutterBluePlusException catch (e) {
      log('FLUTTER BLUE PLUS EXCEPTION - $e');
    } catch (e) {
      log('$e');
    }
  }

  Future<void> checkBluetoothPermission() async {
    var status = await Permission.bluetooth.status;
    var statusBTConnect = await Permission.bluetoothConnect.status;
    var statusBTScan = await Permission.bluetoothScan.status;
    if (!status.isGranted ||
        !statusBTConnect.isGranted ||
        !statusBTScan.isGranted) {
      await _requestBluetoothPermission();
    }
  }

  Future<void> _requestBluetoothPermission() async {
    var status = await Permission.bluetooth.request();
    var statusBTConnect = await Permission.bluetoothConnect.request();
    var statusBTScan = await Permission.bluetoothScan.request();
    if (status.isGranted ||
        statusBTConnect.isGranted ||
        !statusBTScan.isGranted) {
      log('====== Bluetooth permission granted');
    } else {
      openAppSettings();
      log('====== Bluetooth permission denied');
    }
  }

  bool isPermissionGranted = false;
  Future<void> checkNearbyDevicePermission() async {
    var status = await Permission.nearbyWifiDevices.status;
    if (!status.isGranted) {
      await _requestNearbyDevicePermission();
    } else {
      isPermissionGranted = true;
      checkBluetoothPermission();
      update();
    }
  }

  Future<void> _requestNearbyDevicePermission() async {
    var status = await Permission.nearbyWifiDevices.request();
    if (status.isGranted) {
      isPermissionGranted = true;
      update();
      log('Nearby device permission granted');
    } else {
      log('Nearby device permission denied');
    }
  }

  void showBluetoothOffAlert() {
    Get.dialog(AlertDialog(
      title: const Text('Bluetooth is off'),
      content: const Text('Please turn on Bluetooth to continue.'),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: const Text('OK'),
        ),
      ],
    ));
  }
}
