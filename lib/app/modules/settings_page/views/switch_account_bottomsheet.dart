part of 'settings_page_view.dart';

class SwitchAccountBottomsheet extends StatefulWidget {
  const SwitchAccountBottomsheet({super.key});

  @override
  State<SwitchAccountBottomsheet> createState() =>
      _SwitchAccountBottomsheetState();
}

class _SwitchAccountBottomsheetState extends State<SwitchAccountBottomsheet> {
  StreamController<AllBusinessInfoResponseDto> streamController =
      StreamController<AllBusinessInfoResponseDto>();
  Stream<AllBusinessInfoResponseDto> get businessDataDataStream =>
      streamController.stream;

  Future getAllBusinesses() async {
    try {
      final res = await BusinessDetailsRepository.getAllBusinessDetails();
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: GetBuilder<SettingsPageController>(builder: (controller) {
        return CommonBottomSheet(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Switch Account',
                  style: TextStyles.bold(22.sp, fontColor: AppColors.black),
                ),
                Text(
                  'Choose the business you want to see the data',
                  style: TextStyles.semiBold(16.sp, fontColor: AppColors.black),
                ),
                Gap(22.h),
                StreamBuilder<AllBusinessInfoResponseDto>(
                    stream: businessDataDataStream,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return const Text('Error occurred');
                      } else if (snapshot.hasData) {
                        final business = snapshot.data!.data!;
                        return ListView.separated(
                          shrinkWrap: true,
                          itemCount: business.length,
                          separatorBuilder: (context, index) => Gap(10.h),
                          itemBuilder: (context, i) {
                            return GestureDetector(
                              onTap: () {
                                if (appController.selectedBusiness?.id !=
                                    business[i].id) {
                                  setState(() {
                                    appController.selectedBusiness =
                                        business[i];
                                    StorageService.saveBusinessId(
                                        business[i].id!);
                                    controller.homePageController
                                            .selectedDashboardTab =
                                        DashboardTab.invoice;
                                    controller.homePageController.selectedType =
                                        Types.invoice;
                                    controller.homePageController
                                            .selectedInvoiceFilter =
                                        InvoiceFilter.all;
                                    controller.homePageController.onInit();
                                    Get.offAllNamed(Routes.HOME_PAGE);
                                  });
                                } else {
                                  Get.back();
                                }
                              },
                              child: ListTile(
                                contentPadding: EdgeInsets.zero,
                                minVerticalPadding: 0,
                                leading: business[i].logo == null
                                    ? Assets.images.logoSetting
                                        .svg(height: 50, width: 50)
                                    : Container(
                                        height: 50.h,
                                        width: 50.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image:
                                                NetworkImage(business[i].logo!),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                title: Text(
                                  business[i].name ?? '',
                                  style: TextStyles.bold(18.sp),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: (business[i].id ==
                                        StorageService.getBusinessId())
                                    ? CircleAvatar(
                                        radius: 8,
                                        backgroundColor: AppColors.green,
                                        child: Assets.icons.checkTick.svg(
                                            height: 8, color: AppColors.white),
                                      )
                                    : null,
                              ),
                            );
                          },
                        );
                      } else {
                        getAllBusinesses();
                        return const Center(
                            child: SizedBox(
                                height: 50,
                                width: 50,
                                child: CircularProgressIndicator()));
                      }
                    }),
                Gap(10.h),
                GestureDetector(
                  onTap: () {
                    Get.back();
                    Get.toNamed(Routes.BUSINESS_DETAILS_PAGE,
                        arguments: 'Setting');
                  },
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    minVerticalPadding: 0,
                    leading: CircleAvatar(
                      radius: 25.r,
                      backgroundColor: AppColors.grey929da9,
                      child: Assets.icons.add.svg(color: AppColors.white),
                    ),
                    title: Text(
                      'Add Account',
                      style: TextStyles.semiBold(20.sp),
                    ),
                  ),
                ),
                Gap(10.h),
              ],
            ),
          ),
        );
      }),
    );
  }
}
