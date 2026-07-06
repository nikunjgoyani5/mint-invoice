part of 'service_list_page_view.dart';

class ServiceCollectionView extends GetView<ServiceListPageController> {
  const ServiceCollectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (ctrl) {
      return ListView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Obx(() {
            if (controller.isCollectionLoad == false) {
              if (controller.tileTypeMenuSelected) {
                if (controller.collectionList.isNotEmpty) {
                  return ServiceCollectionTileView();
                } else {
                  return Center(
                    heightFactor: 2.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  );
                }
              } else {
                if (controller.collectionList.isNotEmpty) {
                  return const SertviceCollectionCardView();
                } else {
                  return Center(
                    heightFactor: 2.5.sp,
                    child: Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: SizedBox(
                        height: 200.h,
                        child: Lottie.asset(
                            'assets/animation/No_Data_Found.zip',
                            fit: BoxFit.cover),
                      ),
                    ),
                  );
                }
              }
            } else {
              return Padding(
                  padding: EdgeInsets.only(top: 50.h),
                  child: const Center(
                      child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator())));
            }
          }),
        ],
      );
    });
  }
}
