import '../../../../../exports.dart';
import '../../controllers/settings_page_controller.dart';

class DisplayAndFontstyle extends StatefulWidget {
  const DisplayAndFontstyle({super.key});

  @override
  State<DisplayAndFontstyle> createState() => _DisplayAndFontstyleState();
}

class _DisplayAndFontstyleState extends State<DisplayAndFontstyle> {
  List<Map<String, dynamic>> fontStyleList = [
    {
      'name': 'Poppins',
    },
    {
      'name': 'Roboto',
    },
    {
      'name': 'Gilroy',
    },
    {
      'name': 'Quicksand',
    },
  ];
  List<Map<String, Color>> themeColorList = [
    {
      'color': AppColors.green,
    },
    {
      'color': Colors.deepOrange,
    },
    {
      'color': Colors.deepPurple,
    },
    {
      'color': Colors.blueAccent,
    },
    {
      'color': Colors.teal,
    },
  ];

  String? selectedFont;
  Color selectedTheme = AppColors().dynamicThemeColor;
  SettingsPageController settingsPageController = Get.find();

  @override
  void initState() {
    selectedFont = StorageService.getfontStyle();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
          'Display Font Style',
          style:
              TextStyles.semiBold(20.spMax, fontColor: AppColors.blueShade2nd),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: CommonButton(
            onPressed: () {
              StorageService.savefontStyle(selectedFont ?? 'Poppins');
              settingsPageController.update();
              settingsPageController.homePageController.update();
              setState(() {});
              Get.back();
            },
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
            )),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gap(15.h),
          // Text(
          //   'Theme',
          //   style: TextStyles.bold(18.sp, fontColor: AppColors.black),
          // ).paddingSymmetric(horizontal: 20.w),
          // Gap(10.h),
          // ListView.builder(
          //   shrinkWrap: true,
          //   itemCount: themeColorList.length,
          //   itemBuilder: (context, i) {
          //     return GestureDetector(
          //       onTap: () {
          //         AppColors().dynamicThemeColor =
          //             themeColorList[i]['color'] ?? AppColors.green;
          //         selectedTheme = themeColorList[i]['color'] ?? AppColors.green;
          //         setState(() {});
          //       },
          //       child: Container(
          //         height: 55.h,
          //         margin: const EdgeInsets.only(bottom: 3),
          //         padding: EdgeInsets.symmetric(horizontal: 20.w),
          //         alignment: Alignment.centerLeft,
          //         color: AppColors.white,
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             CircleAvatar(
          //               radius: 12.5,
          //               backgroundColor: themeColorList[i]['color'],
          //             ),
          //
          //             /// NEEL
          //             themeColorList[i]['name'] == selectedTheme
          //                 ? Assets.icons.checked.svg(
          //                     height: 16.sp,
          //                     width: 16.sp,
          //                   )
          //                 : const SizedBox.shrink(),
          //
          //             /// ORIGINAL
          //             // CircleAvatar(
          //             //   radius: 10.r,
          //             //   backgroundColor: AppColors().dynamicThemeColor,
          //             // )
          //           ],
          //         ),
          //       ),
          //     );
          //   },
          // ),
          Gap(15.h),
          Text(
            'FONT',
            style: TextStyles.bold(18.sp, fontColor: AppColors.black),
          ).paddingSymmetric(horizontal: 20.w),
          Gap(10.h),
          ListView.builder(
            shrinkWrap: true,
            itemCount: fontStyleList.length,
            itemBuilder: (context, i) {
              return GestureDetector(
                onTap: () {
                  selectedFont = fontStyleList[i]['name'];
                  setState(() {});
                },
                child: Container(
                  height: 55.h,
                  margin: const EdgeInsets.only(bottom: 3),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  alignment: Alignment.centerLeft,
                  color: AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        fontStyleList[i]['name'],
                        style: TextStyles.semiBold(16.sp),
                      ),

                      /// NEEL
                      fontStyleList[i]['name'] == selectedFont
                          ? Assets.icons.checked.svg(
                              height: 16.sp,
                              width: 16.sp,
                            )
                          : const SizedBox.shrink(),

                      /// ORIGINAL
                      // CircleAvatar(
                      //   radius: 10.r,
                      //   backgroundColor: AppColors().dynamicThemeColor,
                      // )
                    ],
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
