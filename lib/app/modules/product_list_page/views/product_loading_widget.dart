import 'package:shimmer/shimmer.dart';

import '../../../../exports.dart';

class ProductLoadingWidget extends StatelessWidget {
  const ProductLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: GridView.builder(
          padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 10.h),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 0.8),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 6,
          itemBuilder: (ctx, i) {
            return Container(
              decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.drawerNameTextColor.withOpacity(0.02),
                        blurRadius: 1.5,
                        offset: const Offset(0, 4)),
                  ],
                  border: Border.all(color: AppColors.matchCardBoarderGray)),
            );
          },
        ));
  }
}
