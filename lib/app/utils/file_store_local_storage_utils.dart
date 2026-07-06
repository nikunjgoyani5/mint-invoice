import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../exports.dart';

class FileStoreLocalStorageUtils {
  static String saveLocalPath = ('/storage/emulated/0/Download');
  static String? taskId;

  static Future prepareSaveDir() async {
    if (Platform.isAndroid) {
      try {
        final savedDir = Directory(saveLocalPath);
        if (!(await savedDir.exists())) {
          await savedDir.create(recursive: true);
        }
        log(savedDir.path.toString());
      } catch (e) {
        log(e.toString());
      }
    } else {
      try {
        Directory documents = await getApplicationDocumentsDirectory();
        if (!(await documents.exists())) {
          await documents.create(recursive: true);
        }
        saveLocalPath = documents.path;
        log('saveLocalPath :- $saveLocalPath');
      } catch (e) {
        log(e.toString());
      }
    }
  }

  static Future shareReport(BuildContext context, String salesReportURL,
      ProgressLoader pl, String btnType) async {
    try {
      await prepareSaveDir();
      String path = await openDownloadedFile(context, salesReportURL, pl,
          btnType: btnType);
      await Share.shareXFiles([XFile(path)]);
    } catch (e) {
      log(e.toString());
    }
  }

  /// WHATSAPP SHARE
  static Future shareByWhatsapp(
      BuildContext context, String url, ProgressLoader pl) async {
    /// == == CHECK WHATSAPP IS INSTALLED OR NOT == ==
    const whatsappUrl = 'whatsapp://send';
    bool canLaunchWhatsApp = await canLaunchUrl(Uri.parse(whatsappUrl));

    /// IF WHATSAPP INSTALLED THEN SHARE FILE
    if (canLaunchWhatsApp == true) {
      if (Platform.isIOS) {
      } else {
        await prepareSaveDir();
        String path =
            await openDownloadedFile(context, url, pl, btnType: 'Whatsapp');
        const MethodChannel channel = MethodChannel('whatsapp_sender');
        await channel.invokeMethod('sendPdf', {'filePath': path});
      }
    } else {
      /// WHATSAPP IS NOT INSTALLED THEN DISPLAY TOAST
      appController.showToast('Whatsapp is not installed');
    }
  }

  /// ##### NEEL #####
  static Future<String> openDownloadedFile(
      BuildContext context, String url, ProgressLoader pl,
      {String? btnType, bool? isOpen}) async {
    await prepareSaveDir();
    await pl.show();

    int index = url.indexOf('/billme/${appController.selectedBusiness?.id}/');
    if (index == -1) {
      await pl.hide();
      log('Path after /billme/ not found in the URL.');
      return '';
    }

    String filePath = url.substring(
        index + '/billme/${appController.selectedBusiness?.id}/'.length);
    String savePath = '$saveLocalPath/$filePath';

    try {
      Dio dio = Dio();

      if (Platform.isIOS) {
        await dio.download(
          url,
          savePath,
          onReceiveProgress: (received, total) {
            if (total != -1) log('DOWNLOAD PROGRESS ##### ${received / total}');
          },
        );
      } else {
        DeviceInfoPlugin plugin = DeviceInfoPlugin();
        AndroidDeviceInfo android = await plugin.androidInfo;

        if (android.version.sdkInt < 33) {
          if (await Permission.storage.request().isGranted) {
            await dio.download(
              url,
              savePath,
              onReceiveProgress: (received, total) {
                if (total != -1) {
                  log('DOWNLOAD PROGRESS ##### ${received / total}');
                }
              },
            );
          } else if (await Permission.storage.request().isPermanentlyDenied) {
            await openAppSettings();
            await pl.hide();
            return '';
          } else {
            await pl.hide();
            appController.showToast('Storage permission denied');
            return '';
          }
        } else {
          await dio.download(
            url,
            savePath,
            onReceiveProgress: (received, total) {
              if (total != -1) {
                log('DOWNLOAD PROGRESS ##### ${received / total}');
              }
            },
          );
        }
      }

      // Open file after download
      if (isOpen ?? true) {
        if (btnType == null || btnType == 'Open In') {
          await OpenFile.open(savePath);
        }
      }

      await pl.hide();
      return savePath;
    } catch (e) {
      log(e.toString());
      await pl.hide();
      appController.showToast('Error downloading file. Please try again.');
      return '';
    }
  }

  /// == == == == == ORIGINAL == == == == ==
  /// DON'T REMOVE IN ANY HOW
  /*static Future<String> openDownloadedFile(
      BuildContext context, String url, ProgressLoader pl,
      {String? btnType, bool? isOpen}) async {
    await prepareSaveDir();
    await pl.show();
    int index = url.indexOf('/billme/');
    String filePath = url.substring(index + '/billme/'.length);
    if (index != -1) {
      log('This Called');
      if (await File('$saveLocalPath/$filePath').exists()) {
        if (isOpen ?? true) {
          if (btnType == null || btnType == 'Open In') {
            log('Open File :- ${'$saveLocalPath/$filePath'}');
            await OpenFile.open('$saveLocalPath/$filePath');
          }
        } else {
          appController.showToast(
              'File Already exist this location : Files/Download/$filePath');
        }
      } else {
        await prepareSaveDir();
        try {
          if (Platform.isIOS) {
            await pl.hide();
          }
          await _flutterMediaDownloaderPlugin.downloadMedia(
              context, url, saveLocalPath);
          if (isOpen ?? true) {
            if (btnType == null || btnType == 'Open In') {
              await OpenFile.open('$saveLocalPath/$filePath');
            }
          }
        } catch (e) {
          log(e.toString());
          await pl.hide();
          appController.showToast('Error download pdf Please try Again');
        }
      }
    } else {
      await pl.hide();
      log('Path after /billme/ not found in the URL.');
    }
    await pl.hide();
    return '$saveLocalPath/$filePath';
  }*/

  static Future<void> printPdf(
      {required BuildContext context,
      required String reportURL,
      required String btnType,
      required ProgressLoader pl}) async {
    try {
      await prepareSaveDir();
      String path =
          await openDownloadedFile(context, reportURL, pl, btnType: btnType);
      File file = File(path);
      final pdfBytes = await file.readAsBytes();
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdfBytes,
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
