import '../../../data/repositories/purchase_return_repository.dart';
import '../../../data/models/all_purchase_return_model.dart';
import '../../../../exports.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../utils/firebase_events.dart';
import '../views/purchase_return_page_view.dart';

class PurchaseReturnPageController extends GetxController {
  TextEditingController searchController = TextEditingController();

  final _isSearchEnable = false.obs;

  bool get isSearchEnable => _isSearchEnable.value;

  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  final _totalPurchaseReturnAmount = 0.0.obs;

  num get totalPurchaseReturnAmount => _totalPurchaseReturnAmount.value;

  set totalPurchaseReturnAmount(num value) =>
      _totalPurchaseReturnAmount.value = value.toDouble();

  StreamController<AllPurchaseReturnModel> streamController =
      StreamController<AllPurchaseReturnModel>();

  Stream<AllPurchaseReturnModel> get purchaseDataStream =>
      streamController.stream;

  List<PurchaseReturnData> searchedPurchaseReturn = [];

  ScrollController scrollController = ScrollController();

  searchPurchaseReturn(String searchText) {
    try {
      if (searchText.isEmpty) {
        searchedPurchaseReturn = purchaseReturnData;
      } else {
        searchedPurchaseReturn = purchaseReturnData
            .where((ele) => (ele.supplier?.name ?? '')
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH CLIENT :: ERROR => $e');
    }
  }

  List<PurchaseReturnData> purchaseReturnData = [];

  getAllPurchaseReturn() async {
    try {
      AllPurchaseReturnModel res =
          await PurchaseReturnRepository.getAllPurchaseReturn(
        businessId: appController.selectedBusiness!.id.toString(),
      );
      totalPurchaseReturnAmount = res.data?.totalamount ?? 0;
      purchaseReturnData = res.data?.purchaseReturnData ?? [];
      searchedPurchaseReturn = purchaseReturnData;
      streamController.sink.add(res);
      update();
    } on DioException catch (e) {
      log('GET ALL PURCHASE RETURN :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL PURCHASE RETURN :: ERROR => $e');
    }
  }

  @override
  void onInit() async {
    FirebaseEvents.setFirebaseEvent('purchase_return_listing_screen', {});
    await getAllPurchaseReturn();
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  onLongPressPurchaseReturn(PurchaseReturnData data) {
    Get.bottomSheet(
      PurchaseReturnActionSheet(data: data),
      isScrollControlled: true,
    );
  }

  updatePurchaseReturnStatus(
    ProgressLoader pl, {
    required String id,
    required bool status,
  }) async {
    Get.back();
    await pl.show();
    try {
      await PurchaseReturnRepository.updatePurchaseReturn(
        purchaseReturnId: id,
        data: {'isPaid': status},
      );
      await getAllPurchaseReturn();
      await pl.hide();
      showSnackBar(
          title: 'Purchase Return',
          message: 'Purchase Return updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('UPDATE PURCHASE RETURN STATUS == DIO EXCEPTION == ${e.response}');
      showSnackBar(
        title: 'Purchase Return',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  deletePurchaseReturn(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      await PurchaseReturnRepository.deletePurchaseReturn(
        purchaseReturnId: id,
        pl: pl,
      );
      await getAllPurchaseReturn();
      await pl.hide();
      appController.showToast('Purchase Return deleted successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE PURCHASE RETURN :: DIO EXCEPTION => ${e.response}');
    } catch (e) {
      log('$e');
    }
  }

  createDuplicatePurchaseReturn(ProgressLoader pl,
      {PurchaseReturnData? purchaseReturn}) async {
    try {
      await pl.show();
      await PurchaseReturnRepository.createDuplicatePurchaseReturn(
          businessId: StorageService.getBusinessId(),
          purchaseReturnID: purchaseReturn!.id!);
      await getAllPurchaseReturn();
      await pl.hide();
      appController.showToast('Purchase Return Created Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE PURCHASE RETURN :: DIO EXCEPTION => ${e.response?.data['message']}');
      showSnackBar(
        title: 'Purchase Return',
        message: e.response?.data['message'],
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('DUPLICATE PURCHASE RETURN :: ERROR => $e');
    }
  }
}
