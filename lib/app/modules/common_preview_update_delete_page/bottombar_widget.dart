import '../../../exports.dart';

class BottomBarWidget extends StatelessWidget {
  final Function()? onPressed;
  final String? title;
  final Widget? assets;

  const BottomBarWidget({super.key, this.title, this.assets, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () {},
      child: Container(
        height: 80.h,
        width: 64.w,
        color: AppColors.transparent,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              assets ??
                  Assets.icons.icWhatsappGray.svg(
                    height: 26.h,
                    width: 26.w,
                    fit: BoxFit.scaleDown,
                  ),
              Gap(8.h),
              Text(
                title ?? '',
                textAlign: TextAlign.center,
                style: TextStyles.semiBold(
                  13.sp,
                  fontColor: AppColors.grey929da9,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
