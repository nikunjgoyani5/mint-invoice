import '../../../exports.dart';

/// PAID * CHECKED * DELIVERED * CLEAR
Widget greenLabel({required String label, double? labelSize}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    height: 25.h,
    decoration: BoxDecoration(
        color: AppColors().dynamicThemeColor.withOpacity(.15),
        borderRadius: BorderRadius.circular(5.r)),
    child: Center(
      child: Text(
        label,
        style: TextStyles.semiBold(labelSize ?? 14.sp,
            fontColor: AppColors().dynamicThemeColor),
      ),
    ),
  );
}

/// UNPAID * UNCHECKED * UNDELIVERED * UNCLEAR
Widget yellowLabel({required String label, double? labelSize}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    height: 25.h,
    // width: 200.w,
    decoration: BoxDecoration(
        color: AppColors.orange.withOpacity(.15),
        borderRadius: BorderRadius.circular(5.r)),
    child: Center(
      child: Text(
        label,
        style: TextStyles.semiBold(
          labelSize ?? 14.sp,
          fontColor: AppColors.orange,
        ),
      ),
    ),
  );
}

/// OVER-DUE
Widget redLabel({required String label, double? labelSize}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    height: 25.h,
    decoration: BoxDecoration(
        color: AppColors.red.withOpacity(.15),
        borderRadius: BorderRadius.circular(5.r)),
    child: Center(
      child: Text(
        label,
        style:
            TextStyles.semiBold(labelSize ?? 14.sp, fontColor: AppColors.red),
      ),
    ),
  );
}

/// DRAFT
Widget draftLabel({String? label, double? labelSize}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w),
    height: 25.h,
    decoration: BoxDecoration(
        color: AppColors.black.withOpacity(.15),
        borderRadius: BorderRadius.circular(5.r)),
    child: Center(
      child: Text(
        label ?? 'Draft',
        style:
            TextStyles.semiBold(labelSize ?? 14.sp, fontColor: AppColors.black),
      ),
    ),
  );
}
