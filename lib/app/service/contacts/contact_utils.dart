// See installation notes below regarding AndroidManifest.xml and Info.plist
import 'dart:developer';

import 'package:flutter_contacts/flutter_contacts.dart';

class ContactUtils {
  static Future<List<Contact>> getContact() async {
// Request contact permission
    if (await FlutterContacts.requestPermission(readonly: true)) {
      List<Contact> contacts = await FlutterContacts.getContacts();

      // Get all contacts (fully fetched)
      return contacts = await FlutterContacts.getContacts(
          withProperties: true, withPhoto: true);
    } else {
      log('Permission denied');
      return [];
    }
  }
}
