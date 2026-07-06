import '../../../../exports.dart';
import '../controllers/home_page_controller.dart';
import 'delivery_card_view.dart';
import 'delivery_tile_view.dart';

class DeliveryNoteView extends StatefulWidget {
  const DeliveryNoteView({super.key});

  @override
  State<DeliveryNoteView> createState() => _DeliveryNoteViewState();
}

class _DeliveryNoteViewState extends State<DeliveryNoteView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            'Delivery Note',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Align(
          alignment: Alignment.bottomCenter,
          child: CommonButton(
              onPressed: () {
                Get.toNamed(
                  Routes.CREATE_DELIVERY_NOTE_PAGE,
                  arguments: [null, null, null],
                );
              },
              radius: 5,
              widget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add,
                    color: AppColors.white,
                    size: 25.sp,
                  ),
                  Gap(5.w),
                  Text(
                    'Create Delivery Note',
                    style: TextStyles.bold(20.sp, fontColor: AppColors.white),
                  ),
                ],
              )).paddingSymmetric(horizontal: 20.w),
        ),
        backgroundColor: AppColors.webBg,
        body: RefreshIndicator(
          onRefresh: () async {
            controller.selectedDeliveryNoteFilter = DeliveryNoteFilter.all;
            controller.getAllBusinessDeliveryNote();
            controller.update();
            return Future<void>.delayed(const Duration(seconds: 2));
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(20.h),
              GetBuilder<HomePageController>(builder: (ctrl) {
                return Container(
                  alignment: Alignment.center,
                  height: 40.h,
                  child: ListView(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: DeliveryNoteFilter.values
                            .map(
                              (e) => Obx(
                                () => GestureDetector(
                                  onTap: () {
                                    controller.onDeliveryNoteFilterChanged(e);
                                  },
                                  child: Padding(
                                    padding: (e.name ==
                                            DeliveryNoteFilter
                                                .values.first.name)
                                        ? EdgeInsets.only(left: 20.sp)
                                        : (e.name ==
                                                DeliveryNoteFilter
                                                    .values.last.name)
                                            ? EdgeInsets.only(right: 20.sp)
                                            : EdgeInsets.zero,
                                    child: AnimatedContainer(
                                      margin: EdgeInsets.only(
                                          right: (e.name ==
                                                  DeliveryNoteFilter
                                                      .values.last.name)
                                              ? 0
                                              : 10.w),
                                      duration: 200.milliseconds,
                                      height: 30.sp,
                                      width: 120.sp,
                                      decoration: BoxDecoration(
                                        color: controller
                                                    .selectedDeliveryNoteFilter ==
                                                e
                                            ? AppColors().dynamicThemeColor
                                            : AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(50.r),
                                      ),
                                      child: Center(
                                        child: Text(
                                          e.name,
                                          style: TextStyles.medium(
                                            15.sp,
                                            fontColor: controller
                                                        .selectedDeliveryNoteFilter ==
                                                    e
                                                ? AppColors.white
                                                : null,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                );
              }),
              Gap(20.sp),
              GetBuilder<HomePageController>(builder: (ctrl) {
                return Obx(() {
                  if (!controller.tileTypeMenuSelected) {
                    return controller.selectedDeliveryNoteFilter.name == 'All'
                        ? DeliveryCardView(
                            type: controller.selectedType,
                            deliveryNoteData:
                                appController.businessDeliveryList,
                          )
                        : controller.selectedDeliveryNoteFilter.name ==
                                'Delivered'
                            ? DeliveryCardView(
                                type: controller.selectedType,
                                deliveryNoteData: appController
                                    .businessDeliveryList
                                    .where((element) =>
                                        element.deliveryStatus == 'Delivered')
                                    .toList(),
                              )
                            : controller.selectedDeliveryNoteFilter.name ==
                                    'Undelivered'
                                ? DeliveryCardView(
                                    type: controller.selectedType,
                                    deliveryNoteData: appController
                                        .businessDeliveryList
                                        .where((element) =>
                                            element.deliveryStatus ==
                                            'Not Delivered')
                                        .toList(),
                                  )
                                : DeliveryCardView(
                                    type: controller.selectedType,
                                    deliveryNoteData: appController
                                        .businessDeliveryList
                                        .where((element) =>
                                            element.deliveryStatus == 'Draft')
                                        .toList(),
                                  );
                  } else {
                    return controller.selectedDeliveryNoteFilter.name == 'All'
                        ? DeliveryTileView(
                            type: controller.selectedType,
                            deliveryNoteData:
                                appController.businessDeliveryList,
                          )
                        : controller.selectedDeliveryNoteFilter.name ==
                                'Delivered'
                            ? DeliveryTileView(
                                type: controller.selectedType,
                                deliveryNoteData: appController
                                    .businessDeliveryList
                                    .where((element) =>
                                        element.deliveryStatus?.toLowerCase() ==
                                        'delivered')
                                    .toList(),
                              )
                            : controller.selectedDeliveryNoteFilter.name ==
                                    'Undelivered'
                                ? DeliveryTileView(
                                    type: controller.selectedType,
                                    deliveryNoteData: appController
                                        .businessDeliveryList
                                        .where((element) =>
                                            element.deliveryStatus
                                                ?.toLowerCase() ==
                                            'not delivered')
                                        .toList(),
                                  )
                                : DeliveryTileView(
                                    type: controller.selectedType,
                                    deliveryNoteData: appController
                                        .businessDeliveryList
                                        .where((element) =>
                                            element.deliveryStatus
                                                ?.toLowerCase() ==
                                            'draft')
                                        .toList(),
                                  );
                  }
                });
              }),
            ],
          ),
        ),
      );
    });
  }
}
