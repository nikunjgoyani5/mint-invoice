import 'dart:ui' as ui;

import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../../exports.dart';
import '../../../data/repositories/signature_repository.dart';
import '../../../utils/firebase_events.dart';
import '../../create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../settings_page/controllers/settings_page_controller.dart';

class SignaturePageController extends GetxController {
  TextEditingController signatureNameController = TextEditingController();
  final GlobalKey<SfSignaturePadState> signatureGlobalKey = GlobalKey();

  final _currentStroke = 5.0.obs;

  get currentStroke => _currentStroke.value;

  set currentStroke(value) => _currentStroke.value = value;

  final _isSignatureDraw = false.obs;

  get isSignatureDraw => _isSignatureDraw.value;

  set isSignatureDraw(value) => _isSignatureDraw.value = value;

  var data = Get.arguments;

  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late SettingsPageController settingsPageController;

  controllerInitialize() {
    if (data == 'Estimate') {
      createEstimatePageController = Get.put(CreateEstimatePageController());
    } else if (data == 'Invoice') {
      createInvoicePageController = Get.find<CreateInvoicePageController>();
    } else {
      settingsPageController = Get.find<SettingsPageController>();
    }
  }

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('create_signature_screen', {});
    controllerInitialize();
    super.onInit();
  }

  void handleClearButtonPressed() {
    if (isSignatureDraw == true) {
      importedSignaturePath = null;
    }
    if (data == 'Estimate') {
      createEstimatePageController.isSavedSignature = false;
      if (createEstimatePageController.signatureImportPath != null) {
        createEstimatePageController.signatureImportPath = null;
      } else {
        isSignatureDraw = false;
        if (signatureGlobalKey.currentState != null) {
          signatureGlobalKey.currentState?.clear();
        }
      }
    } else if (data == 'Invoice') {
      createInvoicePageController.isSavedSignature = false;
      if (createInvoicePageController.signatureImportPath != null) {
        createInvoicePageController.signatureImportPath = null;
      } else {
        isSignatureDraw = false;
        if (signatureGlobalKey.currentState != null) {
          signatureGlobalKey.currentState?.clear();
        }
      }
    } else {
      isSignatureDraw = false;
      if (signatureGlobalKey.currentState != null) {
        signatureGlobalKey.currentState?.clear();
      }
    }

    importedSignaturePath = null;
    update();
  }

  String? importedSignaturePath;

  void importImage() async {
    String? path = importedSignaturePath;

    /// ##### NEEL ##### ///
    try {
      importedSignaturePath = await FileService.pickFileBottomsheet();
      if (importedSignaturePath != null) {
        signatureGlobalKey.currentState?.clear();
        isSignatureDraw = false;
        update();
      }
      importedSignaturePath ??= path;
    } catch (e) {
      log('Import Image Error: $e');
    }
    update();

    /// ##### ORIGINAL ##### ///
    /*if (data == 'Estimate') {
      createEstimatePageController.signatureImportPath =
          await FileService.pickFileBottomsheet();
    } else if (data == 'Invoice') {
      createInvoicePageController.signatureImportPath =
          await FileService.pickFileBottomsheet();
    }*/
  }

  Future<String> saveImageData(Uint8List imageData, ProgressLoader pl) async {
    try {
      if (data == 'Estimate') {
        final directory = await getApplicationDocumentsDirectory();
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
        File imageFile = File('${directory.path}/$fileName');
        await imageFile.writeAsBytes(imageData);
        log('Image saved to: ${imageFile.path}');
        createEstimatePageController.signatureImportPath = imageFile.path;
        createEstimatePageController.isSavedSignature = true;
        createSignature(pl, imageFile.path);
        return imageFile.path;
      } else if (data == 'Invoice') {
        final directory = await getApplicationDocumentsDirectory();
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
        File imageFile = File('${directory.path}/$fileName');
        await imageFile.writeAsBytes(imageData);
        log('Image saved to: ${imageFile.path}');
        createInvoicePageController.signatureImportPath = imageFile.path;
        createInvoicePageController.isSavedSignature = true;
        createSignature(pl, imageFile.path);
        return imageFile.path;
      } else {
        final directory = await getApplicationDocumentsDirectory();
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
        File imageFile = File('${directory.path}/$fileName');
        await imageFile.writeAsBytes(imageData);
        log('Image saved to: ${imageFile.path}');
        createSignature(pl, imageFile.path);
        return imageFile.path;
      }
    } catch (e) {
      log('Error saving image: $e');
      return '';
    }
  }

  Future<void> saveImage(ProgressLoader pl) async {
    final data = await signatureGlobalKey.currentState!.toImage();
    final bytes = await data.toByteData(format: ui.ImageByteFormat.png);

    if (bytes != null) {
      Uint8List imageData = bytes.buffer.asUint8List();
      await saveImageData(imageData, pl);
    } else {
      log('Error: Image data is null');
    }
  }

  createSignature(ProgressLoader pl, String imagePath) async {
    await pl.show();
    try {
      final res = await SignatureRepository.createSignature(
        data: {
          'business': StorageService.getBusinessId(),
          'name': signatureNameController.text,
          'signatureImage': await MultipartFile.fromFile(imagePath),
        },
      );
      log('Responsee :- ${res?.data}');
      if (res?.data['data'] != null) {
        if (data == 'Estimate') {
          createEstimatePageController.selectedSignature =
              res?.data['data']['_id'];
          createEstimatePageController.signatureImportPath =
              res?.data['data']['signatureImage'];
          createEstimatePageController.update();
          log('Signature ID :- ${createEstimatePageController.selectedSignature}');
        } else if (data == 'Invoice') {
          createInvoicePageController.selectedSignature =
              res?.data['data']['_id'];
          createInvoicePageController.signatureImportPath =
              res?.data['data']['signatureImage'];
          createInvoicePageController.update();
          log('Signature ID :- ${createInvoicePageController.selectedSignature}');
        }
      }
      await pl.hide();
      Get.back(closeOverlays: true);
    } on DioException catch (e) {
      await pl.hide();
      log('CREATE Signaturte :: DIO EXCEPTION => $e');
    } catch (e) {
      await pl.hide();
      log('CREATE Signaturte :: ERROR => $e');
    }
  }
}
