import '../../../utils/firebase_events.dart';

import '../../../../exports.dart';
import '../../../data/repositories/setting_module_repository/delete_user_account_repository.dart';

class DeleteAccountController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController otherReasonController = TextEditingController();
  ScrollController scrollController = ScrollController();
  List<Map<String, dynamic>> reasonList = [
    {
      'reason': 'I’m not using the app.',
      'isSelected': false,
    },
    {
      'reason': 'I found a better alternative.',
      'isSelected': false,
    },
    {
      'reason': 'The App Contains Feature that is Non of My Use.',
      'isSelected': false,
    },
    {
      'reason':
          'The app didn’t have the features of functionality I were looking for.',
      'isSelected': false,
    },
    {
      'reason': 'l’m not satisfied with the quality of content.',
      'isSelected': false,
    },
    {
      'reason': 'The app was difficult to navigate.',
      'isSelected': false,
    },
    {
      'reason': 'Other.',
      'isSelected': false,
    },
  ];
  List<Map<String, dynamic>> selectedReasonList = [];

  @override
  onInit() {
    FirebaseEvents.setFirebaseEvent('delete_account_screen', {});
    super.onInit();
  }

  deleteUser(ProgressLoader pl) async {
    await pl.show();
    try {
      Response? res = await SettingsRepository.deleteUserAccount();
      log(res!.data.toString());
      await AuthRepository.logout(isAccountDelete: true);
      appController
          .showToast(res.data['message'] ?? 'Account Deleted Successfully');
      // showSnackBar(
      //   title: 'User',
      //   message: res.data['message'] ?? 'Account Deleted Successfully',
      // );
      log('### => USER DELETED SUCCESS & REDIRECTED TO REGISTER SCREEN <= ###');
    } on DioException catch (e) {
      await pl.hide();
      log('DELETE BUSINESS == DIO EXCEPTION == ${e.response}');
    } catch (e) {
      await pl.hide();
      log('DELETE BUSINESS == ERROR == $e');
    }
    return null;
  }

  /// USER SELECTED MULTIPLE REASONS
  onDoneSelectionReason() {
    try {
      selectedReasonList =
          reasonList.where((e) => e['isSelected'] == true).toList();
    } catch (e) {
      log('ON DONE SELECTION REASON == ERROR == $e');
    }
  }
}
