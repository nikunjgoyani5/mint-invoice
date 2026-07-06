import '../../../exports.dart';
import '../models/all_type_invoice_data_model.dart';
import '../models/delivery_note_model.dart';

class DeliveryNoteRepository {
  static Future<DeliveryNoteModel?> getAllDeliveryNote(
      {required String id}) async {
    try {
      Response? res = await ApiController.get(
        ApiEndpoint.getAllDeliveryNote,
        queryParameters: {'businessId': id},
      );
      return DeliveryNoteModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<GetSingleDeliveryNoteModel?> getDeliveryNoteById(
      {required String deliveId}) async {
    try {
      Response? res = await ApiController.get(
        '${ApiEndpoint.createDeliveryNote}/$deliveId',
      );
      return GetSingleDeliveryNoteModel.fromJson(res?.data);
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDeliveryNote({
    String? businessDetail,
    String? deliveryNumber,
    String? invoiceId,
    String? orderNumber,
    String? invoiceName,
    String? client,
    String? productItems,
    String? deliveryDate,
    String? issueDate,
    String? note,
    String? total,
    String? deliveryType,
    String? deliveryStatus,
    String? attachmentImage,
    bool? isDuplicate,
    bool? hideItems,
    bool? hideItemPrice,
    String? deliveryUrl,
  }) async {
    try {
      Stream<List<int>>? stream;
      int? length;

      if (deliveryUrl != null) {
        File file = File(deliveryUrl);
        stream = file.openRead();
        length = await file.length();
      }

      Response? res = await ApiController.post(
        ApiEndpoint.createDeliveryNote,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (isDuplicate != null) 'isDuplicate': isDuplicate,
          if (invoiceName != null) 'invoiceName': invoiceName,
          if (client != null) 'client': client,
          if (issueDate != null) 'issue_date': issueDate,
          if (orderNumber != null) 'order_number': orderNumber,
          if (deliveryType != null) 'delivery_type': deliveryType,
          if (productItems != null) 'productItems': productItems,
          if (deliveryDate != null) 'deliveryDate': deliveryDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          if (deliveryNumber != null) 'delivery_number': deliveryNumber,
          if (deliveryStatus != '') 'deliveryStatus': deliveryStatus,
          if (attachmentImage != null)
            if (attachmentImage.startsWith('http') == false)
              'thumbnail': await MultipartFile.fromFile(attachmentImage),
          if (deliveryUrl != null && deliveryUrl.isNotEmpty)
            'deliveryNoteUrl': MultipartFile(stream!, length!,
                filename: 'deliveryNote.pdf',
                contentType: DioMediaType.parse('application/pdf')),
        },
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDeliveryNote({
    String? deliveryNoteId,
    String? businessDetail,
    String? invoiceNumber,
    String? orderNumber,
    String? client,
    String? productItems,
    String? deliveryDate,
    String? issueDate,
    String? note,
    String? deliveryNumber,
    String? total,
    String? deliveryType,
    String? deliveryStatus,
    String? attachmentImage,
    bool? hideItemPrice,
    bool? hideItems,
    String? deliveryUrl,
  }) async {
    try {
      Stream<List<int>>? stream;
      int? length;

      if (deliveryUrl != null) {
        File file = File(deliveryUrl);
        stream = file.openRead();
        length = await file.length();
      }

      Response? res = await ApiController.patch(
        ApiEndpoint.updateDeliveryNote + deliveryNoteId!,
        data: {
          if (businessDetail != null) 'business': businessDetail,
          if (invoiceNumber != null) 'invoiceName': invoiceNumber,
          if (client != null) 'client': client,
          if (productItems != null) 'productItems': productItems,
          if (issueDate != null) 'issue_date': issueDate,
          if (note != null) 'note': note,
          if (total != null) 'total': total,
          if (orderNumber != null) 'order_number': orderNumber,
          if (deliveryDate != null) 'deliveryDate': deliveryDate,
          if (deliveryType != null) 'delivery_type': deliveryType,
          if (deliveryStatus != null) 'deliveryStatus': deliveryStatus,
          if (deliveryNumber != null) 'delivery_number': deliveryNumber,
          /*if (attachmentImage != null)
            if (attachmentImage.startsWith('http') == false)
              'thumbnail': await MultipartFile.fromFile(attachmentImage),*/
          'thumbnail': (attachmentImage == null || attachmentImage.isEmpty)
              ? ''
              : (attachmentImage.startsWith('http') == false)
                  ? await MultipartFile.fromFile(attachmentImage)
                  : '',
          if (hideItemPrice != null) 'hideItemPrice': hideItemPrice,
          if (hideItems != null) 'hideItems': hideItems,
          if (deliveryUrl != null && deliveryUrl.isNotEmpty)
            'deliveryNoteUrl': MultipartFile(stream!, length!,
                filename: 'deliveryNote.pdf',
                contentType: DioMediaType.parse('application/pdf')),
        },
      );
      return res;
    } catch (e) {
      log(e.toString());
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDeliveryNote(
      {required String deliveryNoteId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.createDeliveryNote}/$deliveryNoteId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDraftDeliveryNote(
      {required Map<String, dynamic> data}) async {
    try {
      Response? res =
          await ApiController.post(ApiEndpoint.draftDeliveryNote, data: data);
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> updateDraftDeliveryNote(
      {required String deliveryNoteId,
      required Map<String, dynamic> data}) async {
    try {
      Response? res = await ApiController.patch(
        '${ApiEndpoint.draftDeliveryNote}/$deliveryNoteId',
        data: data,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> deleteDraftDeliveryNote(
      {required String deliveryNoteId}) async {
    try {
      Response? res = await ApiController.delete(
          '${ApiEndpoint.draftDeliveryNote}/$deliveryNoteId');
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }

  static Future<Response?> createDuplicateDeliveryNote(
      {required String businessID, required String deliveryNoteId}) async {
    try {
      Response<dynamic>? res = await ApiController.post(
        ApiEndpoint.duplicateDeliveryNote,
        data: {'businessId': businessID, 'noteId': deliveryNoteId},
        isFormdata: false,
      );
      return res;
    } catch (e) {
      return Future.error(e);
    }
  }
}
