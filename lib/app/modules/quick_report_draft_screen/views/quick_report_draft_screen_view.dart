import '../../../../exports.dart';
import '../../../data/models/quick_bill_draft_model.dart';
import '../controllers/quick_report_draft_screen_controller.dart';

class QuickReportDraftScreenView
    extends GetView<QuickReportDraftScreenController> {
  const QuickReportDraftScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuickReportDraftScreenController>(builder: (ctrl) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            'Draft',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
          actions: const [
            /* IconButton(
              onPressed: () {
                // controller.isSearchEnable = !controller.isSearchEnable;
                controller.update();
              },
              icon: Assets.icons.search.svg(),
            ),*/
          ],
        ),
        body: ctrl.isLoadCollection
            ? const Center(
                child: SizedBox(
                    height: 40, width: 40, child: CircularProgressIndicator()))
            : ctrl.draftList.isNotEmpty
                ? ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    itemCount: ctrl.draftList.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                          onTap: () {
                            Get.toNamed(Routes.QUICK_REPORT,
                                arguments: ctrl.draftList[index]);
                          },
                          child: draftCard(ctrl.draftList[index]));
                    },
                  )
                : Center(
                    heightFactor: 4.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  ),
      );
    });
  }

  Widget draftCard(QuickBillDraftData draftData) {
    String time = DateFormat.jm().format(draftData.date ?? DateTime.now());
    bool isDineIn = draftData.orderType == 'Dine-In' ? true : false;
    return Container(
      width: Get.size.width,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(5.r),
          boxShadow: const [
            BoxShadow(
                offset: Offset(0, 3),
                color: AppColors.tileBoxShadow,
                spreadRadius: 0)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  draftData.orderNumber ?? 'Order',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.semiBold(20.sp),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                    color: isDineIn
                        ? AppColors.orange.withOpacity(0.15)
                        : AppColors.lightGreen,
                    borderRadius: BorderRadius.circular(3.59)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                alignment: Alignment.center,
                child: Text(
                  draftData.orderType ?? 'Type',
                  style: TextStyles.semiBold(10.sp,
                      fontColor: isDineIn
                          ? AppColors.orange
                          : AppColors().dynamicThemeColor),
                ),
              ).paddingOnly(left: 10),
            ],
          ),
          Text(
            time,
            style: TextStyles.regular(12.sp, fontColor: AppColors.grey929da9),
          ),
          Gap(15.h),
          const Separator(
            color: AppColors.grayDividerColor,
          ),
          Gap(15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${appController.currencySymbolOnly}${draftData.total?.toStringAsFixed(2) ?? 0}',
                style: TextStyles.semiBold(20.sp,
                    fontColor: AppColors().dynamicThemeColor),
              ),
              Text(
                '${draftData.items} Item',
                style:
                    TextStyles.regular(15.sp, fontColor: AppColors.grey929da9),
              ),
            ],
          ),
        ],
      ),
    ).paddingOnly(top: 12.h, left: 20.w, right: 20.w);
  }
}
