import '../controllers/product_create_page_controller.dart';
import '../../../../exports.dart';

class ProductUnitBottomsheet extends GetView<ProductCreatePageController> {
  const ProductUnitBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCreatePageController>(builder: (controller) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: CommonBottomSheet(
          height: MediaQuery.of(context).size.height - 280.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Unit',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ),
                Gap(10.h),
                CommonTextField(
                  hintText: 'Search...',
                  controller: controller.productUnitSearchController,
                  focusNode: controller.productUnitSearchFocusNode,
                  prefixIcon: SizedBox(
                    height: 18.sp,
                    width: 18.sp,
                    child: Center(child: Assets.icons.search.svg()),
                  ),
                  onChanged: (newVal) async {
                    controller.searchUnit(newVal);
                    controller.update();
                  },
                ),
                Gap(20.h),
                controller.searchProductUnit.isEmpty
                    ? Expanded(
                        child: Center(
                        child: Text(
                          'No Unit Found',
                          style: TextStyles.semiBold(18.sp),
                        ),
                      ))
                    : Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return Container(
                              height: 60.h,
                              padding: EdgeInsets.only(right: 10.w),
                              alignment: Alignment.centerLeft,
                              decoration: BoxDecoration(
                                color: AppColors.webBg,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: RadioListTile(
                                contentPadding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                                activeColor: AppColors.green,
                                dense: true,
                                toggleable: true,
                                value: controller.searchProductUnit[index].unit
                                    .toString(),
                                groupValue:
                                    controller.productUnitController.text,
                                onChanged: (value) {
                                  controller.productUnitController.text =
                                      value.toString();
                                  controller.selectedUnit = {
                                    'name': value.toString(),
                                    'symbol': controller
                                        .searchProductUnit[index].symbol
                                        .toString()
                                  };
                                  log('selectedUnit :- ${controller.selectedUnit}');
                                  controller.update();
                                  Get.back();
                                },
                                title: Text(
                                  controller.searchProductUnit[index].unit
                                      .toString(),
                                  style: TextStyles.semiBold(16.sp),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => const Gap(10),
                          itemCount: controller.searchProductUnit.length,
                        ),
                      )
              ],
            ),
          ),
        ),
      );
    });
  }
}
