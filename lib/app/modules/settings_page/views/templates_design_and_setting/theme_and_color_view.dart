part of '../settings_page_view.dart';

class ThemeAndColorView extends GetView<SettingsPageController> {
  const ThemeAndColorView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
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
            'Theme & Color',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
          child: CommonButton(
              onPressed: null,
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Save',
                    style:
                        TextStyles.semiBold(20.sp, fontColor: AppColors.white),
                  ),
                  Gap(20.h),
                  Assets.icons.nextArrow.svg()
                ],
              )),
        ),
        body: Column(
          children: [
            Gap(20.h),
            Obx(
              () => CarouselSlider(
                carouselController: controller.carasolSliderController,
                options: CarouselOptions(
                    enableInfiniteScroll: false,
                    height: 400.h,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.75.sp,
                    initialPage: 1,
                    autoPlayInterval: const Duration(seconds: 3),
                    autoPlayAnimationDuration:
                        const Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.2,
                    scrollDirection: Axis.horizontal,
                    onPageChanged: (index, reason) {
                      controller.selectedInvoice = index;
                    }),
                items: controller.invoiceTemplateList.map((i) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(i),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
            Gap(10.h),
            Obx(() => Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: controller.invoiceTemplateList
                      .asMap()
                      .entries
                      .map((entry) {
                    return GestureDetector(
                        onTap: () => controller.carasolSliderController
                            .animateToPage(entry.key),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 7.w),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Stylish',
                                style: TextStyles.semiBold(
                                    controller.selectedInvoice != entry.key
                                        ? 16.sp
                                        : 17.sp,
                                    fontColor:
                                        controller.selectedInvoice != entry.key
                                            ? AppColors.grey929da9
                                            : AppColors().dynamicThemeColor),
                              ),
                              controller.selectedInvoice != entry.key
                                  ? Container()
                                  : Container(
                                      width: 8.w,
                                      height: 8.h,
                                      margin: EdgeInsets.only(top: 5.h),
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors().dynamicThemeColor),
                                    ),
                            ],
                          ),
                        ));
                  }).toList(),
                )),
            Gap(22.h),
            Expanded(
              child: Container(
                width: Get.width,
                padding: EdgeInsets.all(20.w),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Theme & Color',
                      style: TextStyles.bold(17.sp),
                    ),
                    Gap(20.h),
                    // CommonDropDownWidget(
                    //     displayText: 'Select Theme & Color',
                    //     isOpenDropDown: false,
                    //     widget: Container(
                    //       padding: EdgeInsets.all(3.sp),
                    //       decoration: BoxDecoration(
                    //           color: AppColors.white,
                    //           borderRadius: BorderRadius.circular(10),
                    //           boxShadow: [
                    //             BoxShadow(
                    //               color:
                    //                   AppColors.blueShade2nd.withOpacity(0.1),
                    //               blurRadius: 2.0,
                    //               spreadRadius: 1.0,
                    //               offset: const Offset(0.0, 2.0),
                    //             ),
                    //           ]),
                    //       child:
                    Wrap(
                        spacing: 12.w,
                        runSpacing: 10,
                        children: List.generate(
                            controller.invoiceColorsList.length,
                            (i) => GestureDetector(
                                  onTap: () {
                                    controller.selectedColor = controller
                                        .invoiceColorsList[i]
                                        .toString();
                                    controller.update();
                                  },
                                  child: CircleAvatar(
                                    radius: 20.r,
                                    backgroundColor:
                                        controller.invoiceColorsList[i],
                                    child: (controller.invoiceColorsList[i]
                                                .toString() !=
                                            controller.selectedColor)
                                        ? null
                                        : Assets.icons.checkTick
                                            .svg(color: AppColors.white),
                                  ),
                                ))),
                    // )),
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
