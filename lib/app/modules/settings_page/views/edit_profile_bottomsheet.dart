part of 'settings_page_view.dart';

class EditProfileBottomsheet extends StatefulWidget {
  const EditProfileBottomsheet({super.key});

  @override
  State<EditProfileBottomsheet> createState() => _EditProfileBottomsheetState();
}

class _EditProfileBottomsheetState extends State<EditProfileBottomsheet> {
  SettingsPageController controller = Get.find();

  @override
  void dispose() {
    controller.businessLogoImagePath = null;
    super.dispose();
  }

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: CommonBottomSheet(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profile',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ),
              Gap(10.h),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: InkWell(
                    onTap: () async {
                      controller.businessLogoImagePath =
                          await FileService.pickFileBottomsheet(
                                isBusinessImage: true,
                              ) ??
                              '';
                      if (controller.businessLogoImagePath == '') {
                        controller.businessLogoImagePath = null;
                      }
                      controller.update();
                      appController.update();
                      setState(() {});
                    },
                    child: CircleAvatar(
                      radius: 45.r,
                      backgroundColor: AppColors.white,
                      child: (appController.selectedBusiness!.logo == null &&
                              controller.businessLogoImagePath == null)
                          ? Assets.images.logoEdit.svg()
                          : (appController.selectedBusiness!.logo != null &&
                                  appController.selectedBusiness!.logo!
                                      .startsWith('http') &&
                                  controller.businessLogoImagePath == null)
                              ? Container(
                                  height: 90.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: NetworkImage(appController
                                          .selectedBusiness!.logo!),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                )
                              : Container(
                                  height: 90.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                      image: FileImage(
                                        File(controller.businessLogoImagePath!),
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                    ),
                  ),
                ),
              ),
              Gap(20.h),
              Text(
                'Business Name',
                style: TextStyles.semiBold(16.sp),
              ),
              Gap(12.h),
              Form(
                key: formKey,
                child: CommonTextField(
                  hintText: 'Enter Name',
                  controller: controller.businessNameController,
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Business Name is Required';
                    }
                    if (val.trim().isEmpty) {
                      controller.businessNameController.clear();
                      return 'Business Name is Required';
                    }
                    return null;
                  },
                  errorBorderSide: const BorderSide(color: AppColors.red),
                  focusedErrorBorderSide:
                      const BorderSide(color: AppColors.red),
                ),
              ),
              Gap(20.h),
              CommonButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      controller.editbusinessImageInfo(pl);
                    }
                  },
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Update',
                        style: TextStyles.semiBold(20.sp,
                            fontColor: AppColors.white),
                      ),
                      Gap(20.h),
                      Assets.icons.nextArrow.svg()
                    ],
                  )),
              Gap(20.h)
            ],
          ),
        ),
      ),
    );
  }
}
