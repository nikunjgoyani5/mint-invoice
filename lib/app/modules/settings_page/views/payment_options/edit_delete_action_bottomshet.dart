part of '../settings_page_view.dart';

class EditDeleteActionBottomshet extends StatelessWidget {
  String page;
  Map<String, dynamic> object;
  EditDeleteActionBottomshet(
      {super.key, required this.page, required this.object});

  SettingsPageController settingsPageController =
      Get.put(SettingsPageController());

  onClickEditBtn() {
    if (page == 'Bank') {
      settingsPageController.openUpdateBankInfoBottomSheet(object);
    } else if (page == 'Paypal') {
      settingsPageController.openUpdatePaypalBottomSheet(object);
    } else if (page == 'Cheque') {
      settingsPageController.openUpdateChequeBottomSheet(object);
    } else if (page == 'Any Other') {
      settingsPageController.openUpdateOtherPaymentBottomSheet(object);
    }
  }

  deleteClientWarningSheet(ProgressLoader pl) {
    Get.back();
    Get.bottomSheet(
      CommonDeleteWarningBottomSheet(
        onCancel: () {
          Get.back();
        },
        onClose: () {
          Get.back();
        },
        onDelete: () async {
          Get.back();
          try {
            await pl.show();
            if (page == 'Bank') {
              await PaymentDetailsRepository.deletePaymentMethod(
                  paymentMethodId: object['id']);
            } else if (page == 'Paypal') {
              await PaymentDetailsRepository.deletePaymentMethod(
                  paymentMethodId: object['_id']);
            } else if (page == 'Cheque') {
              await PaymentDetailsRepository.deletePaymentMethod(
                  paymentMethodId: object['id']);
            } else if (page == 'Any Other') {
              await PaymentDetailsRepository.deletePaymentMethod(
                  paymentMethodId: object['id']);
            } else if (page == 'My Team') {
              await TeamMemberRepository.deleteTeamMember(id: object['_id']);
            }
            await appController.getAllPaymentDetails();
            await pl.hide();
          } catch (e) {
            log(e.toString());
            await pl.hide();
          }
          appController.update();
          settingsPageController.update();
          Get.back();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);
    return CommonBottomSheet(
        child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Actions',
            style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
          ),
          Gap(15.h),
          if (page != 'My Team')
            GestureDetector(
              onTap: onClickEditBtn,
              child: Container(
                height: 50,
                width: Get.width,
                color: AppColors.transparent,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: const BoxDecoration(
                            color: AppColors.f9f9f9, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Assets.icons.editPenWhite.svg(
                            color: AppColors().dynamicThemeColor,
                            height: 25,
                            width: 25),
                      ),
                    ),
                    Gap(30.w),
                    Text(
                      'Edit',
                      style: TextStyles.semiBold(20.sp),
                    )
                  ],
                ),
              ),
            ),
          GestureDetector(
            onTap: () async {
              deleteClientWarningSheet(pl);
            },
            child: Container(
              height: 50,
              width: Get.width,
              color: AppColors.transparent,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      height: 42,
                      width: 42,
                      decoration: const BoxDecoration(
                          color: AppColors.f9f9f9, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Assets.icons.delete.svg(
                          color: AppColors().dynamicThemeColor,
                          height: 25,
                          width: 25),
                    ),
                  ),
                  Gap(30.w),
                  Text(
                    'Delete',
                    style: TextStyles.semiBold(20.sp),
                  )
                ],
              ),
            ),
          ),
          Gap(20.h)
        ],
      ),
    ));
  }
}
