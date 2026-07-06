import '../../exports.dart';

class UserFreeSession {
  static Future<void> updateSessionCount() async {
    int currentCount = StorageService.getUserSessionCount();
    if (currentCount < appController.userSessionCount) {
      currentCount++;
      StorageService.saveUserSessionCount(currentCount);
      log('Session $currentCount recorded.');
    } else {
      log('Session limit reached.');
    }
  }

  static Future<bool> isSessionLimitReached() async {
    int currentCount = StorageService.getUserSessionCount();
    return currentCount >= appController.userSessionCount;
  }
}
