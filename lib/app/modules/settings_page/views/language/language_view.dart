part of '../settings_page_view.dart';

class LanguageView extends GetView<SettingsPageController> {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              controller.selectedLanguage = controller.currentLanguage!;
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Languages',
            style: TextStyles.semiBold(
              20.spMax,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: CommonButton(
            onPressed: () {
              controller.currentLanguage = controller.selectedLanguage;
              Get.back();
            },
            widget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Done',
                  style: TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                ),
                Gap(20.h),
                Assets.icons.nextArrow.svg()
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(50.h),
                Text(
                  'Selected My Language',
                  style: TextStyles.semiBold(
                    18.sp,
                    fontColor: AppColors.blueShade2nd,
                  ),
                ),
                Gap(40.sp),
                ListTile(
                  horizontalTitleGap: 17.sp,
                  leading: SvgPicture.asset(
                    controller.selectedLanguage['image']!,
                  ),
                  title: Text(
                    controller.selectedLanguage['language']!,
                  ),
                  titleTextStyle: TextStyles.semiBold(
                    17.sp,
                    fontColor: AppColors.black,
                  ),
                  trailing: Assets.icons.checked.svg(
                    height: 18.sp,
                    width: 18.sp,
                    fit: BoxFit.scaleDown,
                  ),
                ),
                Gap(40.sp),
                Text.rich(
                  TextSpan(
                    text: 'Choose Your ',
                    style: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors.blueShade2nd,
                    ),
                    children: <InlineSpan>[
                      TextSpan(
                        text: 'Preferred Language',
                        style: TextStyles.semiBold(
                          19.sp,
                          fontColor: AppColors().dynamicThemeColor,
                        ),
                      )
                    ],
                  ),
                ),
                Text(
                  'Please select your language',
                  style: TextStyles.semiBold(
                    15.sp,
                    fontColor: AppColors.grey929da9,
                  ),
                ),
                Gap(40.sp),
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (BuildContext context, int index) =>
                      Divider(
                    color: AppColors.webStock,
                    thickness: 1.0.sp,
                  ),
                  itemCount: controller.languageList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      horizontalTitleGap: 17.sp,
                      leading: SvgPicture.asset(
                        controller.languageList[index]['image']!,
                        height: 22,
                        width: 33,
                        fit: BoxFit.scaleDown,
                      ),
                      title: Text(
                        controller.languageList[index]['language']!,
                      ),
                      titleTextStyle: TextStyles.semiBold(
                        17.sp,
                        fontColor: AppColors.black,
                      ),
                      trailing: controller.languageList[index]['language'] ==
                              controller.selectedLanguage['language']
                          ? Assets.icons.checked.svg(
                              height: 18.sp,
                              width: 18.sp,
                              fit: BoxFit.scaleDown,
                            )
                          : Assets.icons.unchecked.svg(
                              height: 18.sp,
                              width: 18.sp,
                              fit: BoxFit.scaleDown,
                            ),
                      onTap: () {
                        controller.selectedLanguage =
                            controller.languageList[index];
                        controller.update();
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
