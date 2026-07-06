part of '../settings_page_view.dart';

class TextsView extends GetView<SettingsPageController> {
  const TextsView({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Texts',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
          child: CommonButton(
            onPressed: () {},
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Save',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
                Gap(20.h),
                Assets.icons.nextArrow.svg()
              ],
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10.h),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.docTypeList.length,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Document Type',
                            style: TextStyles.bold(17.sp),
                          ),
                          Gap(13.h),
                          CommonDropDownWidget(
                            displayText: controller.docTypeList[index] == ''
                                ? 'Select Document'
                                : controller.docTypeList[index],
                            isOpenDropDown: false,
                            widget: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 12.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: AppColors.d9d9d9),
                              ),
                              child: Column(
                                children: [
                                  controller.documentTypeList.contains(
                                          controller.docTypeList[index])
                                      ? GestureDetector(
                                          onTap: () {
                                            controller.onDropSelect(
                                                controller
                                                    .documentTypeList[index],
                                                index);
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            decoration: const BoxDecoration(
                                                color: Colors.transparent),
                                            margin:
                                                EdgeInsets.only(bottom: 8.h),
                                            child: Row(
                                              children: [
                                                controller.documentTypeList
                                                        .contains(controller
                                                            .docTypeList[index])
                                                    ? Icon(
                                                        Icons.check_box,
                                                        size: 23.h,
                                                        color: AppColors()
                                                            .dynamicThemeColor,
                                                      )
                                                    : Icon(
                                                        Icons
                                                            .check_box_outline_blank,
                                                        size: 23.h,
                                                        color: Colors.black,
                                                      ),
                                                Gap(10.w),
                                                Text(
                                                  controller.docTypeList[index],
                                                  style: TextStyles.medium(
                                                    19.sp,
                                                    fontColor: controller
                                                                    .docTypeList[
                                                                index] ==
                                                            controller
                                                                    .documentTypeList[
                                                                index]
                                                        ? AppColors()
                                                            .dynamicThemeColor
                                                        : AppColors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : const SizedBox.shrink(),
                                  Column(
                                    children: controller.documentTypeList
                                        // .where((d) =>
                                        //     !controller.docTypeList.contains(d))
                                        .map(
                                      (doc) {
                                        return controller.docTypeList
                                                .contains(doc)
                                            ? const SizedBox.shrink()
                                            : GestureDetector(
                                                onTap: () {
                                                  controller.onDropSelect(
                                                      doc, index);
                                                },
                                                child: Container(
                                                  width: double.infinity,
                                                  decoration:
                                                      const BoxDecoration(
                                                          color: Colors
                                                              .transparent),
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  child: Row(
                                                    children: [
                                                      controller.docTypeList[
                                                                  index] ==
                                                              doc
                                                          ? Icon(
                                                              Icons.check_box,
                                                              size: 23.h,
                                                              color: AppColors
                                                                  .green,
                                                            )
                                                          : Icon(
                                                              Icons
                                                                  .check_box_outline_blank,
                                                              size: 23.h,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                      Gap(10.w),
                                                      Text(
                                                        doc,
                                                        style:
                                                            TextStyles.medium(
                                                          19.sp,
                                                          fontColor: controller
                                                                          .docTypeList[
                                                                      index] ==
                                                                  doc
                                                              ? AppColors()
                                                                  .dynamicThemeColor
                                                              : AppColors.black,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                      },
                                    ).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Gap(20.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Headline',
                                      style: TextStyles.semiBold(17.sp,
                                          fontColor: AppColors.blueShade2nd),
                                    ),
                                    Gap(13.h),
                                    CommonTextField(
                                      onChanged: (value) {
                                        controller.update();
                                      },
                                      hintText: 'Enter Headline',
                                      maxLines: 4,
                                      controller: controller
                                          .headLineControllerList[index],
                                      validator: (val) =>
                                          controller.validator(val, 'Headline'),
                                      errorBorderSide: const BorderSide(
                                          color: AppColors.red),
                                      focusedErrorBorderSide: const BorderSide(
                                          color: AppColors.red),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(12.sp),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Note',
                                      style: TextStyles.semiBold(17.sp,
                                          fontColor: AppColors.blueShade2nd),
                                    ),
                                    Gap(13.h),
                                    CommonTextField(
                                      onChanged: (value) {
                                        controller.update();
                                      },
                                      hintText: 'Enter Note',
                                      maxLines: 4,
                                      controller:
                                          controller.noteControllerList[index],
                                      validator: (val) =>
                                          controller.validator(val, 'Headline'),
                                      errorBorderSide: const BorderSide(
                                          color: AppColors.red),
                                      focusedErrorBorderSide: const BorderSide(
                                          color: AppColors.red),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Gap(20.h),
                        ],
                      );
                    },
                  ),
                  Center(
                    child: CommonTextButtonWidget(
                      onPressed: () {
                        appController.closeKeyboard();
                        if (formKey.currentState!.validate()) {
                          controller.saveTextData();
                        }
                      },
                      color: AppColors().dynamicThemeColor,
                      widget: Text(
                        'Add More',
                        style: TextStyles.semiBold(
                          20.sp,
                          fontColor: AppColors().dynamicThemeColor,
                        ),
                      ),
                    ),
                  ),
                  Gap(13.h),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
