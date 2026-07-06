import '../../../../../exports.dart';
import '../../../../data/models/get_supports_model.dart';
import '../../controllers/settings_page_controller.dart';
import 'create_support_screen.dart';

class GetSupportScreen extends StatefulWidget {
  const GetSupportScreen({super.key});

  @override
  State<GetSupportScreen> createState() => _GetSupportScreenState();
}

class _GetSupportScreenState extends State<GetSupportScreen> {
  SettingsPageController controller = Get.find();

  @override
  void initState() {
    controller.getSupportList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (ctrl) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Get Support',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: GestureDetector(
          onTap: () {
            Get.to(() => const CreateSupportScreen());
          },
          child: Container(
            height: 50.h,
            width: 200.w,
            decoration: BoxDecoration(
              color: AppColors().dynamicThemeColor,
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Support Requests',
                    style: TextStyles.medium(
                      18.sp,
                      fontColor: AppColors.white,
                    ),
                  ),
                  Gap(3.w),
                  Icon(
                    Icons.add,
                    size: 20.sp,
                    color: AppColors.white,
                  )
                ],
              ),
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 28.w),
            child: Column(
              children: [
                Gap(20.h),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          controller.selectedSupportIndex = 0;
                          await controller.getSupportList();
                          controller.update();
                        },
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            color: (controller.selectedSupportIndex == 0)
                                ? AppColors().dynamicThemeColor
                                : AppColors.white,
                          ),
                          child: Center(
                            child: Text(
                              'Open Tickets',
                              style: TextStyles.semiBold(
                                16.sp,
                                fontColor:
                                    (controller.selectedSupportIndex == 0)
                                        ? AppColors.white
                                        : AppColors.blueShade2nd,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Gap(18.w),
                    Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          controller.selectedSupportIndex = 1;
                          await controller.getSupportList();
                          controller.update();
                        },
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30.r),
                            color: (controller.selectedSupportIndex == 1)
                                ? AppColors().dynamicThemeColor
                                : AppColors.white,
                          ),
                          child: Center(
                            child: Text(
                              'Closed Tickets',
                              style: TextStyles.semiBold(
                                16.sp,
                                fontColor:
                                    (controller.selectedSupportIndex == 1)
                                        ? AppColors.white
                                        : AppColors.blueShade2nd,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(26.h),
                Expanded(
                  child: GetBuilder<SettingsPageController>(
                    builder: (ctrl) {
                      if (controller.isSupportLoading.value == true) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      } else if (controller.supportDataList?.isEmpty ?? true) {
                        return Center(
                          child: SizedBox(
                            height: 200.h,
                            child: Lottie.asset(
                              'assets/animation/No_Data_Found.zip',
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      } else {
                        return ListView.separated(
                          itemCount: ctrl.supportDataList?.length ?? 0,
                          separatorBuilder: (BuildContext context, int index) =>
                              Gap(10.h),
                          padding: EdgeInsets.only(bottom: 80.h),
                          itemBuilder: (BuildContext context, int index) {
                            SupportData supportData =
                                controller.supportDataList?[index] ??
                                    SupportData();
                            return Container(
                              padding: EdgeInsets.all(18.sp),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.tileBoxShadow,
                                    spreadRadius: 0,
                                    blurRadius: 0,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    supportData.subject ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.semiBold(
                                      18.sp,
                                      fontColor: AppColors.blueShade2nd,
                                    ),
                                  ),
                                  Text(
                                    supportData.description ?? '',
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.medium(
                                      14.sp,
                                      fontColor: AppColors.grey929da9,
                                    ),
                                  ),
                                  Gap(10.h),
                                  supportData.status == 'open'
                                      ? Container(
                                          height: 26.h,
                                          width: 64.w,
                                          decoration: BoxDecoration(
                                            color:
                                                AppColors().dynamicThemeColor,
                                            borderRadius:
                                                BorderRadius.circular(4.r),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Open',
                                              style: TextStyles.semiBold(
                                                14.sp,
                                                fontColor: AppColors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Container(
                                          height: 26.h,
                                          width: 64.w,
                                          decoration: BoxDecoration(
                                            color: AppColors.red,
                                            borderRadius:
                                                BorderRadius.circular(4.r),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Close',
                                              style: TextStyles.semiBold(
                                                14.sp,
                                                fontColor: AppColors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            );
                          },
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
