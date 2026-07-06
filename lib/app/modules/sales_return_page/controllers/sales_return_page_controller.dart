import '../../../data/models/all_sales_return_model.dart';
import '../../../data/repositories/sales_return_repository.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../views/sales_return_page_view.dart';
import '../../../../exports.dart';

class SalesReturnPageController extends GetxController {
  TextEditingController searchController = TextEditingController();

  final _isSearchEnable = false.obs;
  bool get isSearchEnable => _isSearchEnable.value;
  set isSearchEnable(bool value) => _isSearchEnable.value = value;

  onLongPressSalesReturn(SalesData data) {
    Get.bottomSheet(SalesReturnActionSheet(data: data));
  }

  StreamController<AllSalesReturnModel> streamController =
      StreamController<AllSalesReturnModel>();

  Stream<AllSalesReturnModel> get salesDataStream => streamController.stream;

  double totalSalesReturnAmount = 0.0;

  List<SalesData> searchedSalesReturn = [];
  List<SalesData> salesReturnData = [];

  getAllSalesReturn() async {
    try {
      AllSalesReturnModel res = await SalesReturnRepository.getAllSalesReturn(
        businessId: appController.selectedBusiness?.id ?? '',
      );
      totalSalesReturnAmount = res.data?.totalamount?.toDouble() ?? 0.0;
      salesReturnData = res.data?.salesData ?? [];
      searchedSalesReturn = salesReturnData;
      streamController.sink.add(res);
      update();
    } on DioException catch (e) {
      log('GET ALL SALES RETURN ## DIO EXCEPTION ## $e');
    } catch (e) {
      log('GET ALL SALES RETURN ## ERROR ## $e');
    }
  }

  deleteSalesReturn(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      Response? res =
          await SalesReturnRepository.deleteSalesReturn(salesReturnId: id);
      await getAllSalesReturn();
      await pl.hide();
      showSnackBar(
        title: 'Sales Return',
        message:
            '${res?.data['message'] ?? 'Sales Return Deleted Successfully'}',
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
      log('DELETE SALES RETURN ## ERROR ## $e');
    }
  }

  duplicateSalesReturn(ProgressLoader pl, {required String id}) async {
    Get.back();
    await pl.show();
    try {
      Response? res = await SalesReturnRepository.createDuplicateSalesReturn(
        businessId: StorageService.getBusinessId(),
        salesReturnID: id,
      );
      await getAllSalesReturn();
      await pl.hide();
      showSnackBar(
        title: 'Sales Return',
        message:
            '${res?.data['message'] ?? 'Sales Return Created Successfully'}',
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
      log('DELETE SALES RETURN ## ERROR ## $e');
    }
  }

  updateSalesReturnStatus(
    ProgressLoader pl, {
    required String id,
    required bool status,
  }) async {
    Get.back();
    await pl.show();
    try {
      await SalesReturnRepository.updateSalesReturn(
        data: {'isPaid': status},
        salesReturnId: id,
      );
      await getAllSalesReturn();
      await pl.hide();
      showSnackBar(
          title: 'Sales Return', message: 'Sales Return updated successfully');
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: 'Sales Return',
        message: e.response?.data['message'] ?? 'Something went wrong.',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
      log('$e');
    }
  }

  ScrollController scrollController = ScrollController();

  searchSalesReturn(String searchText) {
    try {
      if (searchText.isEmpty) {
        searchedSalesReturn = salesReturnData;
      } else {
        searchedSalesReturn = salesReturnData
            .where((ele) => (ele.client?.name ?? '')
                .toLowerCase()
                .contains(searchText.toLowerCase()))
            .toList();
      }
      update();
    } catch (e) {
      log('SEARCH CLIENT :: ERROR => $e');
    }
  }
}
