part of 'service_list_page_view.dart';

class ServicesView extends GetView<ServiceListPageController> {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (ctrl) {
      return Obx(() {
        if (!appController.isAPiLoading) {
          if (controller.tileTypeMenuSelected) {
            if (controller.serviceList.isNotEmpty) {
              return const ServicesTileView();
            } else {
              return Center(
                heightFactor: 2.5.sp,
                child: Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                ),
              );
            }
          } else {
            if (controller.serviceList.isNotEmpty) {
              return ServicesCardView();
            } else {
              return Center(
                heightFactor: 2.5.sp,
                child: Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: SizedBox(
                    height: 200.h,
                    child: Lottie.asset('assets/animation/No_Data_Found.zip',
                        fit: BoxFit.cover),
                  ),
                ),
              );
            }
          }
        } else {
          return const ProductLoadingWidget();
        }
      });
    });
  }
}
