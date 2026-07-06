import 'package:flutter/cupertino.dart';

import '../../../exports.dart';

class CommonBottomSheet extends StatelessWidget {
  const CommonBottomSheet({
    super.key,
    required this.child,
    this.height,
    this.color,
    this.canCancel = true,
  });
  final Widget child;
  final double? height;
  final Color? color;
  final bool? canCancel;
  @override
  Widget build(BuildContext context) {
    /// === NEW BOTTOMSHEET DESIGN === ///
    return Container(
      width: Get.width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (canCancel != false)
            CupertinoButton(
              onPressed: () {
                Get.back();
              },
              child: const Text('Cancel'),
            ),
          height != null
              ? Flexible(
                  child: child,
                )
              : child,
        ],
      ),
    );

    /// === OLD BOTTOMSHEET DESIGN === ///
    /*return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Assets.images.bottomSheetTop.svg(width: Get.width),
        Container(
          width: Get.width,
          height: height,
          color: color ?? AppColors.white,
          child: child,
        ),
      ],
    );*/
  }
}
