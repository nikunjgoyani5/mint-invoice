import '../../../../../exports.dart';

class PaymentMethodBottomsheet extends StatelessWidget {
  const PaymentMethodBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => CommonBottomSheet(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(20.sp),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: Assets.icons.bankTransfer.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Bank Transfer',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: Assets.icons.paypal.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Paypal',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: Assets.icons.cheque.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Cheque',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 29,
                          backgroundColor: AppColors().dynamicThemeColor,
                          child: Assets.icons.cash.svg(),
                        ),
                        Gap(10.sp),
                        Text(
                          'Cash',
                          style: TextStyles.bold(14.sp),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              Gap(20.sp),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.sp),
                child: GestureDetector(
                  onTap: () {},
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 29,
                        backgroundColor: AppColors().dynamicThemeColor,
                        child: Assets.icons.add.svg(color: AppColors.white),
                      ),
                      Gap(10.sp),
                      Text(
                        'Any Other',
                        style: TextStyles.bold(14.sp),
                      )
                    ],
                  ),
                ),
              ),
              Gap(20.sp),
            ],
          ),
        )));
  }
}
