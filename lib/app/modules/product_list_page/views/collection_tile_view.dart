part of 'product_list_page_view.dart';

class CollectionTileView extends StatelessWidget {
  CollectionTileView({super.key});
  final ProductListPageController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 10.h),
      shrinkWrap: true,
      separatorBuilder: (context, i) => Gap(12.sp),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.collectionList.length,
      itemBuilder: (context, i) {
        ProductCollectionData collection = controller.collectionList[i];
        return InkWell(
          onTap: () {
            controller.openCollectionProductList(
                controller.collectionList[i].products!,
                controller.collectionList[i].name!,
                i,
                collectionID: controller.collectionList[i].id);
          },
          onLongPress: () {
            controller.onCollectionLongPressed(
              controller.collectionList[i],
            );
          },
          child: Container(
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withOpacity(0.02),
                    spreadRadius: 0,
                    blurRadius: 2.8,
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ]),
            padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: AppImageViewer.showNetworkImage(
                      url: collection.thumbnail),
                ),
                Gap(16.sp),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        collection.name ?? '',
                        style: TextStyles.semiBold(16.sp),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(4),
                      Text(
                        '${collection.products?.length ?? 0} Product${(collection.products?.length ?? 0) <= 1 ? '' : 's'}',
                        style: TextStyles.medium(16.sp),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
