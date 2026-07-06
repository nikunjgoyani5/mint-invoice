import '../../../../exports.dart';

class HistoryBatchTileView extends StatefulWidget {
  const HistoryBatchTileView({super.key});

  @override
  State<HistoryBatchTileView> createState() => _HistoryBatchTileViewState();
}

class _HistoryBatchTileViewState extends State<HistoryBatchTileView> {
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
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => Gap(10.h),
      shrinkWrap: true,
      itemCount: 15,
      itemBuilder: (context, i) {
        return batchView(i);
      },
    );
  }
}
