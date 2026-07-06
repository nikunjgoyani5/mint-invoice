part of 'service_list_page_view.dart';

class SertviceCollectionCardView extends StatelessWidget {
  const SertviceCollectionCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: GetBuilder<ServiceListPageController>(builder: (controller) {
        return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 180 / 200,
            ),
            itemCount: controller.collectionList.length,
            itemBuilder: (context, i) {
              ServiceCollectionData collection = controller.collectionList[i];
              return (collection.services == null)
                  ? Container()
                  : GestureDetector(
                      onTap: () {
                        controller.openCollectionServiceList(
                            collection.services!, collection.name!, i,
                            collectionID: collection.id);
                      },
                      onLongPress: () {
                        controller.onCollectionLongPressed(collection);
                      },
                      child: Container(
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
                        // padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 150.h,
                              width: Get.size.width,
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10.r),
                                  topRight: Radius.circular(10.r),
                                ),
                                child: AppImageViewer.showNetworkImage(
                                    url: collection.thumbnail,
                                    boxFit: BoxFit.cover),
                              ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            Text(
                              collection.name ?? '',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyles.bold(18.sp),
                            ).paddingSymmetric(horizontal: 5),
                            // Text(
                            //   collection.name!,
                            //   style: TextStyles.semiBold(15),

                            //   /// DON'T REMOVE OTHERWISE RENDER FLEX ERROR DISPLAY
                            //   overflow: TextOverflow.ellipsis,
                            //   maxLines: 1,
                            // ),
                            // Center(
                            //   child: Container(
                            //     margin: EdgeInsets.symmetric(vertical: 20.sp),
                            //     width: 78,
                            //     height: 90,
                            //     clipBehavior: Clip.hardEdge,
                            //     decoration: BoxDecoration(
                            //       borderRadius: BorderRadius.circular(7),
                            //     ),
                            //     child: AppImageViewer.showNetworkImage(
                            //         url: collection.thumbnail),
                            //   ),
                            // ),
                            // const Spacer(),

                            // /// NEEL
                            // // SizedBox(
                            // //   height: 40.sp,
                            // //   child: ListView.builder(
                            // //     shrinkWrap: true,
                            // //     itemCount: collection.services!.length,
                            // //     itemBuilder: (BuildContext context, int index) {
                            // //       return Text(
                            // //         '• ${collection.services![index].title}',
                            // //         style: TextStyles.semiBold(15.sp,
                            // //             fontColor: AppColors.grey929da9),
                            // //       );
                            // //     },
                            // //   ),
                            // // )

                            // /// ORIGINAL
                            // SizedBox(
                            //   height: 52,
                            //   child: SingleChildScrollView(
                            //     child: ListView(
                            //       physics: const NeverScrollableScrollPhysics(),
                            //       shrinkWrap: true,
                            //       children: [
                            //         if (collection.services != null)
                            //           for (int j = 0;
                            //               j < collection.services!.length;
                            //               j++)
                            //             Text(
                            //               '• ${collection.services![j].title}',
                            //               style: TextStyles.semiBold(15.sp,
                            //                   fontColor: AppColors.grey929da9),
                            //             )
                            //       ],
                            //     ),
                            //   ),
                            // )
                          ],
                        ),
                      ),
                    );
            });
      }),
    );
  }
}
