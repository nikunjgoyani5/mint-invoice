import '../../../../exports.dart';
import '../controllers/invoice_tracker_controller.dart';

class InvoiceTrackerCardView extends GetView<InvoiceTrackerController> {
  const InvoiceTrackerCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 60.h, left: 20.w, right: 20.w),
      child: GetBuilder<InvoiceTrackerController>(builder: (ctrl) {
        return GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 185 / 286,
          ),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.invoiceTrackerData.length,
          itemBuilder: (context, index) {
            var data = controller.invoiceTrackerData[index];
            return Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: const [
                  BoxShadow(
                      color: AppColors.tileBoxShadow,
                      spreadRadius: 0,
                      blurRadius: 0,
                      offset: Offset(0, 3)),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 13.57.sp, vertical: 8.11.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          height: 25.h,
                          width: 63.w,
                          decoration: BoxDecoration(
                            color: data.isPaid! == true
                                ? AppColors().dynamicThemeColor.withOpacity(.15)
                                : AppColors.orange.withOpacity(.15),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Center(
                            child: Text(
                              data.isPaid! == true ? 'Paid' : 'Unpaid',
                              style: TextStyles.semiBold(
                                12.sp,
                                fontColor: data.isPaid! == true
                                    ? AppColors().dynamicThemeColor
                                    : AppColors.orange,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      data.name!,
                      maxLines: 2,
                      style: TextStyles.semiBold(
                        19.sp,
                        fontColor: AppColors.blueShade2nd,
                      ),
                    ),
                    Text(
                      'Administration',
                      style: TextStyles.medium(
                        13.sp,
                        fontColor: AppColors.c545454,
                      ),
                    ),
                    Center(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10.h),
                        width: 73,
                        height: 85,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Image.file(
                          File(controller.invoiceTrackerData[index].image!),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        data.description!,
                        style: TextStyles.medium(
                          16.sp,
                          fontColor: AppColors.grey929da9,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Gap(8.h),
                    const Separator(color: AppColors.d9d9d9),
                    Gap(4.h),
                    Text(
                      '\$ : ${data.amount}',
                      style: TextStyles.semiBold(
                        18.sp,
                        fontColor: AppColors().dynamicThemeColor,
                      ),
                    ),
                    Text(
                      data.date!,
                      style: TextStyles.medium(
                        13.sp,
                        fontColor: AppColors.c666666,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
