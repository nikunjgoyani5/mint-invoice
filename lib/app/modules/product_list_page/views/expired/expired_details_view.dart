import '../../../../../exports.dart';

class ExpiredDetailsView extends StatefulWidget {
  const ExpiredDetailsView({super.key});

  @override
  State<ExpiredDetailsView> createState() => _ExpiredDetailsViewState();
}

class _ExpiredDetailsViewState extends State<ExpiredDetailsView> {
  bool isSelectedExpiredBatch = true;

  Widget batchView(int index) {
    return Container(
      margin: index == 14 ? EdgeInsets.only(bottom: 10.h) : null,
      padding: EdgeInsets.all(10.sp),
      width: Get.width,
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
      child: Row(
        children: [
          Container(
            height: 65.h,
            width: 65.w,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(Assets.icons.productTest.path))),
          ),
          Gap(10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Batch 00$index',
                style: TextStyles.bold(16.sp),
              ),
              Gap(2.h),
              Text(
                'Unit: 200',
                style:
                    TextStyles.semiBold(14.sp, fontColor: AppColors.grey929da9),
              ),
            ],
          ),
          const Spacer(),
          Text(
            '22 Aug, 2024',
            style: TextStyles.semiBold(14.sp, fontColor: AppColors.grey929da9),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
          'Expired',
          style: TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Gap(20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                    onTap: () async {
                      setState(() {
                        isSelectedExpiredBatch = true;
                      });
                    },
                    child: AnimatedContainer(
                      duration: 200.milliseconds,
                      height: 35.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                        color: isSelectedExpiredBatch == true
                            ? AppColors().dynamicThemeColor
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                      child: Center(
                        child: Text(
                          'Expired Batches',
                          style: TextStyles.medium(
                            16.sp,
                            fontColor: isSelectedExpiredBatch == true
                                ? AppColors.white
                                : null,
                          ),
                        ),
                      ),
                    )),
                Gap(16.sp),
                GestureDetector(
                    onTap: () async {
                      setState(() {
                        isSelectedExpiredBatch = false;
                      });
                    },
                    child: AnimatedContainer(
                      duration: 200.milliseconds,
                      height: 35.h,
                      width: 185.w,
                      decoration: BoxDecoration(
                        color: isSelectedExpiredBatch == false
                            ? AppColors().dynamicThemeColor
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                      child: Center(
                        child: Text(
                          'Expired Batch\'s History',
                          style: TextStyles.medium(
                            16.sp,
                            fontColor: isSelectedExpiredBatch == false
                                ? AppColors.white
                                : null,
                          ),
                        ),
                      ),
                    )),
              ],
            ),
            Gap(15.h),
            Expanded(
                child: ListView.separated(
              separatorBuilder: (context, index) => Gap(10.h),
              shrinkWrap: true,
              itemCount: 15,
              itemBuilder: (context, i) {
                return batchView(i);
              },
            ))
          ],
        ),
      ),
    );
  }
}
