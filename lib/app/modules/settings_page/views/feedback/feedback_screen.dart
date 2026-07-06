import '../../../../utils/firebase_events.dart';

import '../../../../../exports.dart';
import '../../controllers/settings_page_controller.dart';

class FeedbackScreen extends StatelessWidget {
  double? rating;
  FeedbackScreen({super.key, this.rating});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: false);
    return GetBuilder<SettingsPageController>(
        init: SettingsPageController(),
        initState: (state) {
          FirebaseEvents.setFirebaseEvent('feedback_screen', {});
          SettingsPageController settingController =
              Get.put(SettingsPageController());
          if (rating != null) {
            if (rating == 1) {
              settingController.selectedFeedbackIconId =
                  settingController.feedbackIconList[0]['id'];
            }
            if (rating == 2) {
              settingController.selectedFeedbackIconId =
                  settingController.feedbackIconList[1]['id'];
            }
            if (rating == 3) {
              settingController.selectedFeedbackIconId =
                  settingController.feedbackIconList[2]['id'];
            }
            if (rating == 4) {
              settingController.selectedFeedbackIconId =
                  settingController.feedbackIconList[3]['id'];
            }
            if (rating == 5) {
              settingController.selectedFeedbackIconId =
                  settingController.feedbackIconList[4]['id'];
            }
          }
        },
        builder: (controller) {
          return GestureDetector(
            onTap: () {
              appController.closeKeyboard();
            },
            child: Scaffold(
              appBar: AppBar(
                scrolledUnderElevation: 0,
                leading: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Center(child: Assets.icons.backArrow.svg()),
                ),
                title: Text(
                  'Feedback',
                  style: TextStyles.semiBold(20.spMax,
                      fontColor: AppColors.blueShade2nd),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: EdgeInsets.all(20.sp),
                child: CommonButton(
                  onPressed: () {
                    controller.onSubmitFeedback(pl);
                  },
                  widget: Text(
                    'Submit',
                    style: TextStyles.semiBold(
                      18.sp,
                      fontColor: AppColors.white,
                    ),
                  ),
                ),
              ),
              body: Center(
                child: SingleChildScrollView(
                  controller: controller.scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(28.h),
                      Center(
                        child: Text(
                          'Please rate',
                          style: TextStyles.bold(
                            24.sp,
                            fontColor: AppColors.blueShade2nd,
                          ),
                        ),
                      ),
                      Gap(5.h),
                      Center(
                        child: Text(
                          'What do you think of our upload process?',
                          textAlign: TextAlign.center,
                          style: TextStyles.medium(
                            18.sp,
                            fontColor: AppColors.grey929da9,
                          ),
                        ),
                      ),
                      Gap(26.h),
                      Center(
                        child: SizedBox(
                          height: 50.h,
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: controller.feedbackIconList.length,
                            scrollDirection: Axis.horizontal,
                            separatorBuilder:
                                (BuildContext context, int index) => Gap(20.w),
                            itemBuilder: (BuildContext context, int index) {
                              Map<String, dynamic> data =
                                  controller.feedbackIconList[index];
                              return GestureDetector(
                                onTap: () {
                                  controller.selectedFeedbackIconId =
                                      data['id'];
                                  controller.update();
                                },
                                child: SvgPicture.asset(
                                  data['icon'],
                                  color: (controller.selectedFeedbackIconId ==
                                          data['id'])
                                      ? controller.colorMap[index] ??
                                          AppColors.grey929da9
                                      : AppColors.grey929da9,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Gap(28.h),
                      const Divider(color: AppColors.grayDividerColor),
                      Gap(28.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          'What makes you feel this way?',
                          textAlign: TextAlign.start,
                          style: TextStyles.semiBold(
                            20.sp,
                            fontColor: AppColors.blueShade2nd,
                          ),
                        ),
                      ),
                      Gap(26.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Wrap(
                            spacing: 10,
                            // runSpacing: 2,
                            children: controller.feedBackTypeList.map((type) {
                              return ChoiceChip(
                                label: Text(type),
                                labelStyle: TextStyles.medium(
                                  16.sp,
                                  fontColor: AppColors.blueShade2nd,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6.r),
                                  side: BorderSide(
                                    color: controller.selectedFeedbackTypeList
                                            .contains(type)
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.grayDividerColor,
                                  ),
                                ),
                                showCheckmark: false,
                                selected: controller.selectedFeedbackTypeList
                                    .contains(type),
                                selectedColor: AppColors()
                                    .dynamicThemeColor
                                    .withOpacity(0.2),
                                backgroundColor: AppColors.white,
                                onSelected: (bool selected) {
                                  controller.selectedFeedbackTypeList
                                          .contains(type)
                                      ? controller.selectedFeedbackTypeList
                                          .remove(type)
                                      : controller.selectedFeedbackTypeList
                                          .add(type);
                                  controller.update();
                                },
                              );
                            }).toList()),
                      ),
                      Gap(24.h),
                      const Divider(color: AppColors.grayDividerColor),
                      Gap(24.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Text(
                          'Tell us more:',
                          style: TextStyles.semiBold(
                            20.sp,
                            fontColor: AppColors.blueShade2nd,
                          ),
                        ),
                      ),
                      Gap(13.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: CommonTextField(
                          hintText: 'Write your feedback here',
                          controller: controller.feedbackController,
                        ),
                      ),
                      Gap(28.h),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
