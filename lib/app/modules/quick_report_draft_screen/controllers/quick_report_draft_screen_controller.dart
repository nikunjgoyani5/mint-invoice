import '../../../../exports.dart';
import '../../../data/models/quick_bill_draft_model.dart';
import '../../../data/repositories/quick_bill_repository.dart';
import '../../../utils/firebase_events.dart';

class QuickReportDraftScreenController extends GetxController {
  bool isLoadCollection = false;
  QuickBillDraftModel? collectionData;

  List<QuickBillDraftData> draftList = [];

  final count = 0.obs;

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('POS_draft_screen', {});
    getAllCollectionOfProduct();
    super.onInit();
  }

  Future<void> getAllCollectionOfProduct() async {
    isLoadCollection = true;
    try {
      final res = await QuickBillRepository.getQuickBillDraftList(
          businessId: StorageService.getBusinessId());
      collectionData = res;
      draftList = res.data!;
      isLoadCollection = false;
      update();
    } on DioException catch (e) {
      isLoadCollection = false;
      log('Quick Bill Draft List :: DIO ERROR :: ${e.response}');
    } catch (e) {
      isLoadCollection = false;
      log('Quick Bill Draft List ERROR :: $e');
    }
    update();
  }
}
