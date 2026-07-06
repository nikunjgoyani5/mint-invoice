import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/models/purchase_list_model.dart';
import '../../../data/repositories/purchase_list_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../views/purchase_list_page_view.dart';

class PurchaseListPageController extends GetxController {
  TextEditingController searchController = TextEditingController();

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  StreamController<PurchaseListModel> streamController =
      StreamController<PurchaseListModel>();
  Stream<PurchaseListModel> get purchaseListDataStream =>
      streamController.stream;

  ScrollController scrollController = ScrollController();

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('purchase_list_screen', {});
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    super.onInit();
  }

  Future getAllPurchaseList() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      PurchaseListModel res = await PurchaseListRepository.getAllPurchaseList(
        id: StorageService.getBusinessId(),
      );
      purchaseListData = res.data?.purchaseData ?? [];
      searchedPurchaseList = purchaseListData;
      streamController.sink.add(res);
      update();
    } catch (e) {
      log(e.toString());
    }
  }

  List<PurchaseListData> purchaseListData = [];
  List<PurchaseListData> searchedPurchaseList = [];

  searchPurchaseList(String searchText) {
    try {
      if (searchText.isEmpty) {
        searchedPurchaseList = purchaseListData;
      } else {
        searchedPurchaseList = purchaseListData
            .where((element) => (element.supplier?.name?.toLowerCase() ?? '')
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  onLongPressPurchaseList(PurchaseListData data) {
    Get.bottomSheet(
      PurchaseListActionSheet(data: data),
      isScrollControlled: true,
    );
  }

  void onPressedDuplicatePurchaseList(ProgressLoader pl,
      {PurchaseListData? data}) async {
    Get.back();
    await pl.show();
    try {
      await PurchaseListRepository.createDuplicatePurchaseList(
        purchaseListID: data!.id!,
      );
      await getAllPurchaseList();
      await pl.hide();
      showSnackBar(
        title: 'Purchase List',
        message: 'Purchase List Created Successfully',
      );
    } on DioException catch (e) {
      await pl.hide();
      log('DUPLICATE PURCHASE LIST == DIO EXCEPTION == ${e.response?.data}');
    } catch (e) {
      await pl.hide();
      log('DUPLICATE PURCHASE LIST == ERROR == $e');
    }
  }

  deleteDraftPurchaseList(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      await PurchaseListRepository.deleteDraftPurchaseList(id: id);
      await getAllPurchaseList();
      await pl.hide();
      appController.showToast('Purchase List Deleted');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE DRAFT PURCHASE LIST == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE DRAFT PURCHASE LIST == ERROR == $e');
    }
  }

  deletePurchaseList(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      await PurchaseListRepository.deletePurchaseList(purchaseListId: id);
      await getAllPurchaseList();
      await pl.hide();
      appController.showToast('Purchase List Deleted Successfully');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE PURCHASE LIST == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE PURCHASE LIST == ERROR == $e');
    }
  }
}
