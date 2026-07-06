import '../../../exports.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    this.onPressed,
    required this.widget,
    this.radius,
    this.color,
    this.height,
  });

  final VoidCallback? onPressed;
  final Widget widget;
  final double? radius;
  final Color? color;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: AppColors.c545454,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 10.r)),
        backgroundColor: color ?? AppColors().dynamicThemeColor,
        elevation: 0,
        padding: EdgeInsets.zero,
        fixedSize: Size(
          Get.width,
          height ?? 50.sp,
        ),
      ),
      onPressed: onPressed != null
          ? () {
              HapticFeedback.vibrate();
              onPressed!();
            }
          : null,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // if (onPressed != null)
          //   Container(
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(10.r),
          //       image: const DecorationImage(
          //         image: AssetImage(
          //           'assets/animation/btn_effect_2.gif',
          //         ),
          //         opacity: 0.5,
          //       ),
          //     ),
          //   ),
          widget,
        ],
      ),
    );
  }
}

class QtyButton extends StatelessWidget {
  QtyButton({
    super.key,
    required this.onQtyChanged,
    this.onQtyTap,
    this.initialValue = 0,
    this.totalQty,
    this.height = 23,
    this.width = 61,
    this.svgRemove,
    this.page,
  }) {
    quantity = initialValue;
    controller.text = '$initialValue';
  }

  final Function(int, int) onQtyChanged;
  final Function()? onQtyTap;
  final int? initialValue;
  final int? totalQty;
  final double? height;
  final double? width;
  final SvgPicture? svgRemove;
  final String? page;

  final _quantity = 0.obs;

  get quantity => _quantity.value;

  set quantity(value) => _quantity.value = value;

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    /// NEEL
    return Obx(() => quantity == 0
        ? Container(
            decoration: BoxDecoration(
                color: AppColors().dynamicThemeColor.withOpacity(.15),
                border: Border.all(
                    color: AppColors().dynamicThemeColor, width: 1.5),
                borderRadius: BorderRadius.circular(50.r)),
            height: height,
            width: /*width*/ 100.w,
            child: InkWell(
              child: Center(
                child: Text(
                  'Add +',
                  style: TextStyles.bold(
                    18.sp,
                    fontColor: AppColors().dynamicThemeColor,
                  ),
                ),
              ),
              onTap: () {
                HapticFeedback.vibrate();
                if (totalQty != 0) {
                  quantity++;
                }
                onQtyChanged.call(quantity, totalQty ?? 0);
              },
            ))
        : Container(
            decoration: BoxDecoration(
                color: AppColors().dynamicThemeColor,
                border: Border.all(
                    color: AppColors().dynamicThemeColor, width: 1.5),
                borderRadius: BorderRadius.circular(50.r)),
            height: height,
            width: /*width*/ 100.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    HapticFeedback.vibrate();
                    if (quantity > initialValue) {
                      quantity = initialValue;
                    }
                    quantity--;
                    onQtyChanged.call(quantity, totalQty ?? 0);
                  },
                  child: Material(
                    shape: const CircleBorder(),
                    clipBehavior: Clip.hardEdge,
                    color: AppColors.transparent,
                    child: SizedBox(
                      height: 35.h,
                      width: 35.w,
                      child: Center(
                          child: (initialValue == 1 && svgRemove != null)
                              ? svgRemove
                              : Assets.icons.remove.svg(width: 15.w)),
                    ),
                  ),
                ),
                Expanded(
                  child: TextField(
                    style:
                        TextStyles.semiBold(16.sp, fontColor: AppColors.white),
                    decoration: const InputDecoration(
                      isDense: true,
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.white,
                        ),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    textAlign: TextAlign.center,
                    controller: controller,
                    readOnly: true,
                    onTap: onQtyTap,
                  ),
                ),
                // GestureDetector(
                //   onTap: onQtyTap,
                //   child: Text(
                //     initialValue.toString().padLeft(2, '0'),
                //     style:
                //         TextStyles.semiBold(16.sp, fontColor: AppColors.white),
                //   ),
                // ),
                InkWell(
                  onTap: () {
                    HapticFeedback.vibrate();
                    quantity++;
                    onQtyChanged.call(quantity, totalQty ?? 0);
                  },
                  child: Material(
                    shape: const CircleBorder(),
                    clipBehavior: Clip.hardEdge,
                    color: AppColors.transparent,
                    child: SizedBox(
                      height: 25.h,
                      width: 35.w,
                      child: Center(
                        child: Assets.icons.add.svg(
                          colorFilter: const ColorFilter.mode(
                            AppColors.white,
                            BlendMode.srcIn,
                          ),
                          width: 15.w,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ));

    /// ORIGINAL
    /// === === === === === === === === === ===
    // return Obx(() => quantity == 0
    //     ? Container(
    //         decoration: BoxDecoration(
    //             color: AppColors().dynamicThemeColor.withOpacity(.15),
    //             border: Border.all(color: AppColors().dynamicThemeColor, width: 1.5),
    //             borderRadius: BorderRadius.circular(50.r)),
    //         height: height,
    //         width: width,
    //         child: InkWell(
    //           child: Center(
    //             child: Text(
    //               'Add +',
    //               style: TextStyles.bold(
    //                 18.sp,
    //                 fontColor: AppColors().dynamicThemeColor,
    //               ),
    //             ),
    //           ),
    //           onTap: () {
    //             /// NEEL
    //             HapticFeedback.vibrate();
    //             if (totalQty != 0) {
    //               quantity++;
    //             }
    //             onQtyChanged.call(quantity, totalQty ?? 0);
    //
    //             /// ORIGINAL
    //             // HapticFeedback.vibrate();
    //             // quantity++;
    //             // onQtyChanged.call(quantity);
    //           },
    //         ))
    //     : Container(
    //         decoration: BoxDecoration(
    //             color: AppColors().dynamicThemeColor,
    //             border: Border.all(color: AppColors().dynamicThemeColor, width: 1.5),
    //             borderRadius: BorderRadius.circular(50.r)),
    //         height: height,
    //         width: width,
    //         child: Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           mainAxisSize: MainAxisSize.min,
    //           children: [
    //             InkWell(
    //               onTap: () {
    //                 HapticFeedback.vibrate();
    //                 if (quantity > initialValue) {
    //                   quantity = initialValue;
    //                 }
    //                 quantity--;
    //                 onQtyChanged.call(quantity, totalQty ?? 0);
    //               },
    //               child: Material(
    //                 shape: const CircleBorder(),
    //                 clipBehavior: Clip.hardEdge,
    //                 color: AppColors.transparent,
    //                 child: SizedBox(
    //                   height: 35.h,
    //                   width: 35.w,
    //                   child: Center(
    //                       child: (initialValue == 1 && svgRemove != null)
    //                           ? svgRemove
    //                           : Assets.icons.remove.svg(width: 15.w)),
    //                 ),
    //               ),
    //             ),
    //             Text(
    //               /// NEEL
    //               initialValue.toString().padLeft(2, '0'),
    //
    //               /// ORIGINAL
    //               // quantity.toString().padLeft(2, '0'),
    //               style: TextStyles.semiBold(16.sp, fontColor: AppColors.white),
    //             ),
    //             InkWell(
    //               onTap: () {
    //                 HapticFeedback.vibrate();
    //                 quantity++;
    //                 onQtyChanged.call(quantity, totalQty ?? 0);
    //               },
    //               child: Material(
    //                 shape: const CircleBorder(),
    //                 clipBehavior: Clip.hardEdge,
    //                 color: AppColors.transparent,
    //                 child: SizedBox(
    //                   height: 25.h,
    //                   width: 35.w,
    //                   child: Center(
    //                     child: Assets.icons.add.svg(
    //                       colorFilter: const ColorFilter.mode(
    //                         AppColors.white,
    //                         BlendMode.srcIn,
    //                       ),
    //                       width: 15.w,
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ),
    //           ],
    //         ),
    //       ));
  }
}
