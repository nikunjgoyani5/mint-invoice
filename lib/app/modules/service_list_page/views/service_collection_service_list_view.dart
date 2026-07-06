part of 'service_list_page_view.dart';

class ServiceCollectionServiceListView extends StatefulWidget {
  int index = 0;
  String? collectionID;
  ServiceCollectionServiceListView({
    super.key,
    required this.index,
    this.collectionID,
  });

  @override
  State<ServiceCollectionServiceListView> createState() =>
      _ServiceCollectionServiceListViewState();
}

class _ServiceCollectionServiceListViewState
    extends State<ServiceCollectionServiceListView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceListPageController>(builder: (controller) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            child: Center(child: Assets.icons.backArrow.svg()),
            onTap: () {
              Get.back();
            },
          ),
          title: Text(
            '${controller.selectedCollection[0].name}',
            style:
                TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CommonTextField(
                  radius: BorderRadius.circular(50),
                  hintText: 'Search...',
                  fillColor: AppColors.white,
                  controller: controller.searchCollectionServiceListController,
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(child: Assets.icons.search.svg()),
                  ),
                  onChanged: (newVal) {
                    controller.searchService(newVal, widget.index);
                  },
                ),
                Gap(20.h),
                ServicesCardView(
                  page: 'CollectionList',
                  collectionID: widget.collectionID,
                )
                // Expanded(
                //   child: GridView.builder(
                //     shrinkWrap: true,
                //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                //       crossAxisCount: 2,
                //       crossAxisSpacing: 16,
                //       mainAxisSpacing: 16,
                //       childAspectRatio: 185 / 275,
                //     ),
                //     itemBuilder: (context, index) {
                //       var service = widget.collectionViewModel.services![index];
                //       return GestureDetector(
                //         onTap: () {
                //           controller.onTapService(service);
                //         },
                //         child: Container(
                //           decoration: BoxDecoration(
                //             color: AppColors.white,
                //             borderRadius: BorderRadius.circular(10.r),
                //           ),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Padding(
                //                 padding: EdgeInsets.symmetric(
                //                     horizontal: 14.sp, vertical: 8.sp),
                //                 child: Column(
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: [
                //                     Text(
                //                       service.title!,
                //                       style: TextStyles.semiBold(16.sp),
                //                     ),
                //                     Center(
                //                       child: Container(
                //                         margin:
                //                             EdgeInsets.symmetric(vertical: 15.h),
                //                         width: 78,
                //                         height: 90,
                //                         clipBehavior: Clip.hardEdge,
                //                         decoration: BoxDecoration(
                //                           borderRadius: BorderRadius.circular(7),
                //                         ),
                //                         child: Builder(
                //                           builder: (context) {
                //                             if (service.thumbnail != null) {
                //                               return Image.network(
                //                                 service.thumbnail!,
                //                                 width: 78,
                //                                 height: 90,
                //                                 fit: BoxFit.cover,
                //                               );
                //                             } else {
                //                               return Assets.icons.box.svg(
                //                                 fit: BoxFit.cover,
                //                                 width: 78,
                //                                 height: 90,
                //                               );
                //                             }
                //                           },
                //                         ),
                //                       ),
                //                     ),
                //                     Text(
                //                       service.description!,
                //                       style: TextStyles.medium(14.sp,
                //                           fontColor: AppColors.grey929da9),
                //                       maxLines: 3,
                //                       overflow: TextOverflow.ellipsis,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //               const Spacer(),
                //               const Separator(
                //                 color: AppColors.d9d9d9,
                //               ),
                //               Padding(
                //                 padding: const EdgeInsets.symmetric(
                //                     horizontal: 10, vertical: 8),
                //                 child: Row(
                //                   mainAxisAlignment:
                //                       MainAxisAlignment.spaceBetween,
                //                   children: [
                //                     Text(
                //                       '${appController.currencySymbol} ${service.priceWithTax ?? service.priceWithoutTax}',
                //                       style: TextStyles.semiBold(18.sp,
                //                           fontColor: AppColors().dynamicThemeColor),
                //                     ),
                //                     QtyButton(
                //                       initialValue: service.selectedQuantity ?? 0,
                //                       onQtyChanged: (val) {
                //                         controller.onChangeQtyFunc(val, service);
                //                         for (var element
                //                             in appController.businessServices) {
                //                           if (element == service) {
                //                             element.selectedQuantity = val;
                //                           }
                //                         }
                //                         setState(() {
                //                           service.selectedQuantity = val;
                //                         });
                //                       },
                //                     )
                //                   ],
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       );
                //     },
                //     itemCount: searchedItems.length,
                //     // itemCount: widget.collectionViewModel!.services!.length,
                //   ),
                // ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
