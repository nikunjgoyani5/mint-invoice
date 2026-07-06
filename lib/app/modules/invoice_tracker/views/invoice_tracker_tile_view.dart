import '../../../../exports.dart';
import '../controllers/invoice_tracker_controller.dart';

class InvoiceTrackerTileView extends GetView<InvoiceTrackerController> {
  const InvoiceTrackerTileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 60.h, right: 20.w, left: 20.w),
      child: GetBuilder<InvoiceTrackerController>(builder: (ctrl) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => Gap(12.sp),
          itemCount: controller.invoiceTrackerData.length,
          itemBuilder: (context, index) {
            final data = controller.invoiceTrackerData[index];
            return Container(
              height: 120,
              width: Get.width,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(5.r),
                boxShadow: const [
                  BoxShadow(
                      color: AppColors.tileBoxShadow,
                      spreadRadius: 0,
                      blurRadius: 0,
                      offset: Offset(0, 3)),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: GestureDetector(
                      onLongPress: () {},
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18) +
                            const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                margin:
                                    const EdgeInsets.only(bottom: 8, right: 8),
                                width: 44,
                                height: 44,
                                clipBehavior: Clip.hardEdge,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Center(
                                  child: Image.file(File(data.image!)),
                                  // child: Assets.images.businessDetailsTop.image(
                                  //   fit: BoxFit.cover,
                                  //   width: 44,
                                  //   height: 44,
                                  // ),
                                  // child: Visibility(
                                  //   visible: index % 2 == 0,
                                  //   replacement: Assets.icons.box.svg(
                                  //     width: 44,
                                  //     height: 44,
                                  //   ),
                                  //   child: Assets.images.businessDetailsTop.image(
                                  //     fit: BoxFit.cover,
                                  //     width: 44,
                                  //     height: 44,
                                  //   ),
                                  // ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data.name!,
                                    style: TextStyles.semiBold(16.sp),
                                  ),
                                  Gap(5.h),
                                  Text(
                                    data.description!,
                                    style: TextStyles.medium(14.sp,
                                        fontColor: AppColors.grey929da9),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '\$ : ${data.amount}',
                                    style: TextStyles.semiBold(18.sp,
                                        fontColor:
                                            AppColors().dynamicThemeColor),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      data.date!,
                                      // '06 March 2024',
                                      style: TextStyles.medium(12.sp,
                                          fontColor: AppColors.c666666),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Separator(
                    color: AppColors.d9d9d9,
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 18, right: 18, bottom: 8, top: 8),
                      child: Row(
                        children: [
                          Text(
                            'Administration',
                            style: TextStyles.medium(
                              13.sp,
                              fontColor: AppColors.c666666,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            height: 30.h,
                            width: 62.w,
                            decoration: BoxDecoration(
                              color: data.isPaid! == true
                                  ? AppColors()
                                      .dynamicThemeColor
                                      .withOpacity(.15)
                                  : AppColors.orange.withOpacity(.15),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                data.isPaid! == true ? 'Paid' : 'Unpaid',
                                style: TextStyles.semiBold(
                                  15.sp,
                                  fontColor: data.isPaid! == true
                                      ? AppColors().dynamicThemeColor
                                      : AppColors.orange,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
