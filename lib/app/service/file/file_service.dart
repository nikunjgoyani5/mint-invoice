import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../exports.dart';
import '../../modules/settings_page/controllers/settings_page_controller.dart';

enum PickerMode { file, gallery, camera }

class FileService {
  static Future<PermissionStatus?> storagePermission() async {
    try {
      PermissionStatus status = await Permission.storage.request();
      return status;
    } catch (e) {
      log('STORAGE PERMISSION ERROR == $e');
    }
    return null;
  }

  static Future<String?> pickFile(PickerMode pickerMode) async {
    try {
      if (pickerMode == PickerMode.file) {
        PermissionStatus? status = await storagePermission();
        if (status!.isGranted) {
          FilePickerResult? result = await FilePicker.platform.pickFiles(
            type: FileType.image,
            allowCompression: false,
          );

          if (result != null) {
            File file = File(result.files.single.path!);
            return file.path;
          }
          return null;
        } else {
          return null;
        }
      }

      final ImagePicker picker = ImagePicker();
      XFile? image;
      if (pickerMode == PickerMode.gallery) {
        image = await picker.pickImage(source: ImageSource.gallery);
      } else if (pickerMode == PickerMode.camera) {
        image = await picker.pickImage(source: ImageSource.camera);
      }
      if (image != null) {
        return image.path;
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  static Future<String?> pickFileBottomsheet(
      {bool isBusinessImage = false}) async {
    final imagePath = await Get.bottomSheet(
      FilePickerBottomSheet(
        isBusinessImage: isBusinessImage,
        callback: (PickerMode pickerMode) async {
          String? res = await FileService.pickFile(pickerMode);
          Get.back(result: res);
        },
      ),
    );

    if (imagePath != null && File(imagePath).existsSync()) {
      try {
        Directory tempDir = await getTemporaryDirectory();
        String newPath = '${tempDir.path}/cropped_image.jpg';
        File newFile = await File(imagePath).copy(newPath);

        // Crop image
        CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: newFile.path, // Use temp path

          uiSettings: [
            AndroidUiSettings(
              statusBarColor: AppColors().dynamicThemeColor,
              activeControlsWidgetColor: AppColors().dynamicThemeColor,
              backgroundColor: AppColors.blueShade2nd,
              toolbarTitle: 'Cropper',
              toolbarColor: AppColors().dynamicThemeColor,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false,
              aspectRatioPresets: [
                CropAspectRatioPreset.square,
              ],
            ),
            IOSUiSettings(
              title: 'Cropper',
              aspectRatioPresets: [
                CropAspectRatioPreset.square,
              ],
            ),
          ],
        );

        return croppedFile?.path;
      } catch (e) {
        log('Error cropping image: $e');
        return null;
      }
    } else {
      log('File does not exist: $imagePath');
      return null;
    }
  }
}

class FilePickerBottomSheet extends StatelessWidget {
  final bool? isBusinessImage;

  const FilePickerBottomSheet(
      {super.key, required this.callback, this.isBusinessImage = false});

  final Function(PickerMode) callback;

  @override
  Widget build(BuildContext context) {
    return CommonBottomSheet(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose Photo!',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ).paddingOnly(left: 15.sp),
          Gap(20.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /*Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () => callback(PickerMode.file),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.green,
                        child: Icon(
                          Icons.attach_file,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const Gap(10),
                    Text(
                      'From File',
                      style: TextStyles.semiBold(16.sp),
                    ),
                  ],
                ),
              ),*/
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () => callback(PickerMode.gallery),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.green,
                        child: Icon(
                          Icons.add_photo_alternate,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const Gap(10),
                    Text(
                      'From Gallery',
                      style: TextStyles.semiBold(16.sp),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () => callback(PickerMode.camera),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.green,
                        child: Icon(
                          Icons.add_a_photo,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const Gap(10),
                    Text(
                      'From Camera',
                      style: TextStyles.semiBold(16.sp),
                    ),
                  ],
                ),
              ),
              (isBusinessImage == true &&
                      appController.selectedBusiness?.logo != null)
                  ? Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () async {
                              Get.back();
                              Get.back();
                              SettingsPageController settingController =
                                  Get.find();
                              await settingController.removeBusinessImage();
                            },
                            child: const CircleAvatar(
                              radius: 20,
                              backgroundColor: AppColors.green,
                              child: Icon(
                                Icons.delete,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          const Gap(10),
                          Text(
                            'Remove',
                            style: TextStyles.semiBold(16.sp),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
          Gap(30.sp),
        ],
      ),
    );

    /// ORIGINAL
    // return Container(
    //   width: double.infinity,
    //   decoration: BoxDecoration(
    //     color: AppColors.white,
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
    //   ),
    //   child: Column(
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       Gap(4.sp),
    //       Container(
    //         height: 4,
    //         width: 80,
    //         decoration: BoxDecoration(
    //             color: AppColors.grey929da9,
    //             borderRadius: BorderRadius.circular(50)),
    //       ),
    //       Gap(20.sp),
    //       Text(
    //         'Choose Photo!',
    //         style: TextStyles.bold(20.sp),
    //       ),
    //       Gap(20.sp),
    //       Row(
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           Expanded(
    //             child: Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 InkWell(
    //                   onTap: () => callback(PickerMode.file),
    //                   child:  CircleAvatar(
    //                     radius: 20,
    //                     backgroundColor: AppColors().dynamicThemeColor,
    //                     child: Icon(
    //                       Icons.attach_file,
    //                       color: AppColors.white,
    //                     ),
    //                   ),
    //                 ),
    //                  Gap(10),
    //                 Text(
    //                   'From File',
    //                   style: TextStyles.semiBold(16.sp),
    //                 ),
    //               ],
    //             ),
    //           ),
    //           Expanded(
    //             child: Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 InkWell(
    //                   onTap: () => callback(PickerMode.gallery),
    //                   child:  CircleAvatar(
    //                     radius: 20,
    //                     backgroundColor: AppColors().dynamicThemeColor,
    //                     child: Icon(
    //                       Icons.add_photo_alternate,
    //                       color: AppColors.white,
    //                     ),
    //                   ),
    //                 ),
    //                  Gap(10),
    //                 Text(
    //                   'From Gallery',
    //                   style: TextStyles.semiBold(16.sp),
    //                 ),
    //               ],
    //             ),
    //           ),
    //           Expanded(
    //             child: Column(
    //               mainAxisSize: MainAxisSize.min,
    //               children: [
    //                 InkWell(
    //                   onTap: () => callback(PickerMode.camera),
    //                   child:  CircleAvatar(
    //                     radius: 20,
    //                     backgroundColor: AppColors().dynamicThemeColor,
    //                     child: Icon(
    //                       Icons.add_a_photo,
    //                       color: AppColors.white,
    //                     ),
    //                   ),
    //                 ),
    //                  Gap(10),
    //                 Text(
    //                   'From Camera',
    //                   style: TextStyles.semiBold(16.sp),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ],
    //       ),
    //       Gap(30.sp)
    //     ],
    //   ),
    // );
  }
}
