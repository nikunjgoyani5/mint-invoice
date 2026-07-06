import '../../../exports.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDbService {
  static Future<void> addOrUpdateUserInFirestore(String deviceId) async {
    CollectionReference usersRef =
        FirebaseFirestore.instance.collection('newUserWithDeviceId');

    // Check if the device ID already exists
    QuerySnapshot querySnapshot =
        await usersRef.where('deviceId', isEqualTo: deviceId).get();

    if (querySnapshot.docs.isNotEmpty) {
      // If device ID exists, update the existing document
      String existingDocId = querySnapshot.docs.first.id;
      await usersRef.doc(existingDocId).update({
        'updatedAt': FieldValue.serverTimestamp(),
      });
      log('Device ID exists, updating user: $existingDocId');
    } else {
      // If device ID does not exist, create a new document
      await usersRef.doc(deviceId).set({
        'deviceId': deviceId,
        'createdAt': FieldValue.serverTimestamp(),
      });
      log('New user created with device ID: $deviceId');
    }
  }
}
