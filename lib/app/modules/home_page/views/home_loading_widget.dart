import 'package:shimmer/shimmer.dart';

import '../../../../exports.dart';
import '../controllers/home_page_controller.dart';

class HomeLoadingWidget extends GetView<HomePageController> {
  const HomeLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return controller.tileTypeMenuSelected
        ? Expanded(
            child: Shimmer.fromColors(
                baseColor: const Color(0xffDCE2EB),
                highlightColor: Colors.grey[100]!,
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: 4,
                  itemBuilder: (ctx, i) {
                    return Container(
                      width: Get.size.width,
                      height: 135.h,
                      decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.drawerNameTextColor
                                    .withOpacity(0.02),
                                blurRadius: 1.5,
                                offset: const Offset(0, 4)),
                          ],
                          border: Border.all(
                              color: AppColors.matchCardBoarderGray)),
                    ).paddingOnly(bottom: 10);
                  },
                )),
          )
        : Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: SizedBox(
              height: 200.h,
              child: ListView.builder(
                padding: const EdgeInsets.only(left: 10, right: 10),
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (ctx, i) {
                  return Container(
                    height: 200.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: AppColors.drawerNameTextColor
                                  .withOpacity(0.02),
                              blurRadius: 1.5,
                              offset: const Offset(0, 4)),
                        ],
                        border:
                            Border.all(color: AppColors.matchCardBoarderGray)),
                  ).paddingOnly(right: 10);
                },
              ),
            ));
  }
}
