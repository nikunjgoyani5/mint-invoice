import '../../../../../exports.dart';
import '../../../../utils/firebase_events.dart';
import '../../controllers/settings_page_controller.dart';

class CreateSupportScreen extends StatefulWidget {
  const CreateSupportScreen({super.key});

  @override
  State<CreateSupportScreen> createState() => _CreateSupportScreenState();
}

class _CreateSupportScreenState extends State<CreateSupportScreen> {
  final SettingsPageController controller = Get.find();

  @override
  void initState() {
    FirebaseEvents.setFirebaseEvent('create_support_screen', {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
    return WillPopScope(
      onWillPop: () async {
        controller.sEmailController.clear();
        controller.sSubjectController.clear();
        controller.sDescriptionController.clear();
        controller.sAttachImage = '';
        return true;
      },
      child: GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
          appBar: AppBar(
            shape: const Border(
                bottom: BorderSide(color: AppColors.appbarBorder, width: 3)),
            scrolledUnderElevation: 0,
            leading: InkWell(
              onTap: () {
                Get.back();
                controller.sEmailController.clear();
                controller.sSubjectController.clear();
                controller.sDescriptionController.clear();
                controller.sAttachImage = '';
              },
              child: Center(child: Assets.icons.backArrow.svg()),
            ),
            title: Text(
              'Get Support',
              style: TextStyles.semiBold(20.spMax,
                  fontColor: AppColors.blueShade2nd),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.all(20.sp),
            child: CommonButton(
              onPressed: () {
                if (controller.supportFormKey.currentState!.validate()) {
                  controller.createSupport(pl);
                }
              },
              widget: Text(
                'Send Request',
                style: TextStyles.semiBold(
                  20.sp,
                  fontColor: AppColors.white,
                ),
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Form(
              key: controller.supportFormKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(
                      15.sp,
                    ),
                    Text(
                      'Email',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Email',
                      controller: controller.sEmailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Enter Email';
                        }
                        if (val.isEmail == false) {
                          return 'Enter valid Email';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Subject',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Subject',
                      controller: controller.sSubjectController,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'Enter Subject';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Description',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    CommonTextField(
                      hintText: 'Enter Description',
                      controller: controller.sDescriptionController,
                      maxLines: 5,
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return 'enter Description';
                        }
                        return null;
                      },
                      errorBorderSide: const BorderSide(color: AppColors.red),
                      focusedErrorBorderSide:
                          const BorderSide(color: AppColors.red),
                    ),
                    Gap(20.h),
                    Text(
                      'Attach Image',
                      style: TextStyles.semiBold(16.sp),
                    ),
                    Gap(12.h),
                    GetBuilder<SettingsPageController>(builder: (ctrl) {
                      return GestureDetector(
                        onTap: () async {
                          controller.sAttachImage =
                              (await FileService.pickFileBottomsheet()) ?? '';
                          controller.update();
                        },
                        child: Container(
                            padding: EdgeInsets.only(left: 20.sp, right: 5.sp),
                            height: 55.h,
                            width: Get.width,
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              border: Border.all(
                                width: 1,
                                color: const Color(0xffD8DDE3),
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(10.r),
                              ),
                            ),
                            child: Row(
                              children: [
                                Assets.icons.attachPhoto.svg(
                                  height: 18.sp,
                                  width: 18.sp,
                                ),
                                Gap(10.w),
                                (controller.sAttachImage.isEmpty)
                                    ? Text(
                                        'Attach Document',
                                        style: TextStyles.medium(16.sp,
                                            fontColor: AppColors.grey929da9),
                                      )
                                    : Padding(
                                        padding: const EdgeInsets.all(3),
                                        child: SizedBox(
                                          width: 80,
                                          child: Image.file(
                                            File(controller.sAttachImage),
                                          ),
                                        ),
                                      ),
                                (controller.sAttachImage.isNotEmpty)
                                    ? InkWell(
                                        onTap: () {
                                          controller.sAttachImage = '';
                                          controller.update();
                                        },
                                        child: Icon(
                                          Icons.cancel,
                                          color: AppColors.red,
                                          size: 20.sp,
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ],
                            )),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
