import '../../../../../exports.dart';
import '../../../../data/models/quick_bill_model.dart';
import '../../controllers/quick_report_controller.dart';

class PosBillPrintBottomSheet extends GetView<QuickReportController> {
  final QuickBillData data;

  const PosBillPrintBottomSheet(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(QuickReportController());
    return GetBuilder<QuickReportController>(builder: (ctrl) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Please Select POS and print Bill',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ).paddingOnly(left: 20.w),
          Gap(20.h),
          Container(
            height: 200,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: ctrl.items.isNotEmpty
                ? ListView.builder(
                    itemCount: ctrl.items.isNotEmpty ? ctrl.items.length : 0,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {
                          String mac = ctrl.items[index].macAdress;
                          ctrl.connect(mac);
                          ctrl.selectedMacAd = mac;
                          log(ctrl.selectedMacAd);
                          ctrl.update();
                        },
                        title: Text('Name: ${ctrl.items[index].name}'),
                        subtitle:
                            Text('MacAddress: ${ctrl.items[index].macAdress}'),
                        trailing:
                            ctrl.items[index].macAdress == ctrl.selectedMacAd
                                ? Assets.icons.checkTick.svg()
                                : const SizedBox.shrink(),
                      );
                    },
                  )
                : (ctrl.progress == true)
                    ? const Center(child: CircularProgressIndicator())
                    : const Center(
                        child: Text('Please search your device.'),
                      ),
          ),
          Row(
            children: [
              Expanded(
                  child: InkWell(
                onTap: () {
                  ctrl.getBluetooth();
                },
                child: Container(
                  height: 60,
                  color: AppColors.blueShade2nd,
                  child: Center(
                    child: Text(
                      ctrl.progress ? ctrl.msjprogress : 'Search Device',
                      style: TextStyles.semiBold(20.sp,
                          fontColor: AppColors.white),
                    ),
                  ),
                ),
              )),
              Expanded(
                  child: InkWell(
                onTap: () async {
                  if (ctrl.selectedMacAd == '') {
                    appController.showToast('Please select a printer.');
                  } else {
                    if (data.orderType == 'Dine-In') {
                      await ctrl.printRapidBill(
                          billType: data.orderType ?? '',
                          isReport: false,
                          data: data);
                      await controller.clearProductCart();
                      Get.back();
                      controller.onPressedCartBack();
                      appController.showToast('Bill printed successfully');
                    } else {
                      Get.back();
                      await ctrl.printRapidBill(
                          billType: data.orderType ?? '',
                          isReport: false,
                          data: data);
                      Get.bottomSheet(
                        isDismissible: false,
                        CommonBottomSheet(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Do you want to print Token ?',
                                    style: TextStyles.semiBold(20.sp),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Get.back();
                                      },
                                      icon: const Icon(Icons.close))
                                ],
                              ).paddingOnly(left: 20.w),
                              Gap(20.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                      onPressed: () {
                                        Get.offAllNamed(Routes.HOME_PAGE);
                                      },
                                      child: const Text('No')),
                                  ElevatedButton(
                                      onPressed: () async {
                                        await ctrl.printRapidBill(
                                            billType: data.orderType ?? '',
                                            isReport: true,
                                            data: data);
                                        await controller.clearProductCart();
                                        Get.back();
                                        Get.back();
                                        controller.onPressedCartBack();
                                        appController.showToast(
                                            'Bill printed successfully');
                                      },
                                      child: const Text('Yes')),
                                ],
                              ),
                              Gap(20.h),
                            ],
                          ),
                        ),
                        isScrollControlled: true,
                      );
                    }
                  }
                },
                child: Container(
                  height: 60,
                  color: AppColors().dynamicThemeColor,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Print Bill',
                          style: TextStyles.semiBold(20.sp,
                              fontColor: AppColors.white),
                        ),
                        Gap(20.sp),
                        Assets.icons.nextArrow.svg()
                      ],
                    ),
                  ),
                ),
              )),
            ],
          ), /* Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  ctrl.getBluetooth();
                },
                child: ctrl.progress
                    ? const SizedBox(width: 25, height: 25, child: CircularProgressIndicator.adaptive(strokeWidth: 1, backgroundColor: Colors.white))
                    : Text(ctrl.progress ? ctrl.msjprogress : 'Search Device'),
              ),
              const SizedBox(
                width: 20,
              ),
              ElevatedButton(
                  onPressed: () {
                    if (type == 'Dine-In') {
                      ctrl.printRapidBill(billType: type, isReport: false, data: data);
                      Get.offAllNamed(Routes.HOME_PAGE);
                    } else {
                      Get.back();
                      ctrl.printRapidBill(billType: type, isReport: false, data: data);
                      Get.bottomSheet(
                        isDismissible: false,
                        CommonBottomSheet(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Do you want to print Token ?',
                                    style: TextStyles.semiBold(20.sp),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        Get.offAllNamed(Routes.HOME_PAGE);
                                      },
                                      icon: const Icon(Icons.close))
                                ],
                              ).paddingOnly(left: 20.w),
                              Gap(20.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                      onPressed: () {
                                        Get.offAllNamed(Routes.HOME_PAGE);
                                      },
                                      child: const Text('No')),
                                  ElevatedButton(
                                      onPressed: () {
                                        ctrl.printRapidBill(billType: type, isReport: true, data: data);
                                        Get.offAllNamed(Routes.HOME_PAGE);
                                      },
                                      child: const Text('Yes')),
                                ],
                              ),
                              Gap(20.h),
                            ],
                          ),
                        ),
                        isScrollControlled: true,
                      );
                    }
                  },
                  child: const Text('Print Bill')),
            ],
          )*/
        ],
      );
    }).paddingSymmetric(vertical: 20.h);
  }
}
