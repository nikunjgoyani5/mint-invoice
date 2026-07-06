part of 'product_create_page_view.dart';

class AddAttributeBottomsheetView extends GetView<ProductCreatePageController> {
  const AddAttributeBottomsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: CommonBottomSheet(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Add Attributes',
              style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
            ),
            Obx(() => ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  separatorBuilder: (context, index) => const Gap(8),
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Label',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              Autocomplete<String>(
                                optionsMaxHeight: 150,
                                optionsViewOpenDirection:
                                    OptionsViewOpenDirection.up,
                                optionsBuilder:
                                    (TextEditingValue textEditingValue) {
                                  if (textEditingValue.text == '') {
                                    return const Iterable<String>.empty();
                                  }
                                  return controller.attributesList
                                      .where((String option) {
                                    return option.toLowerCase().contains(
                                        textEditingValue.text.toLowerCase());
                                  });
                                },
                                fieldViewBuilder: (context,
                                    textEditingController,
                                    focusNode,
                                    onFieldSubmitted) {
                                  controller.attributesControllerList[index]
                                      .label = textEditingController;
                                  return CommonTextField(
                                    controller: controller
                                        .attributesControllerList[index].label,
                                    hintText: 'Label',
                                    focusNode: focusNode,
                                    onSubmitted: (p0) => onFieldSubmitted(),
                                  );
                                },
                                onSelected: (String selection) {
                                  log('You just selected $selection');
                                },
                              )
                            ],
                          ),
                        ),
                        Gap(12.sp),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Value',
                                style: TextStyles.semiBold(14.sp),
                              ),
                              Gap(10.sp),
                              CommonTextField(
                                controller: controller
                                    .attributesControllerList[index].value,
                                keyboardType: TextInputType.name,
                                hintText: 'Enter Value',
                                validator: (p0) {
                                  if (p0 == null || p0.isEmpty) {
                                    return S.of(context).pleaseEnterAPostalCode;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                  itemCount: controller.attributesControllerList.length,
                )),
            TextButton.icon(
              onPressed: controller.addMoreAttributePressed,
              icon: Assets.icons.add.svg(),
              label: Text(
                'Add More',
                style: TextStyles.semiBold(14, fontColor: AppColors.green),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.sp),
              child: CommonButton(
                widget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Continue',
                      style: TextStyles.semiBold(
                        18,
                        fontColor: AppColors.white,
                      ),
                    ),
                    const Gap(10),
                    Assets.icons.nextArrow.svg(),
                  ],
                ),
                onPressed: controller.continueAttributePressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
