import '../../../../exports.dart';
import '../../quick_report/views/quick_report_main_screen.dart';
import '../controllers/home_page_controller.dart';
import 'delivery_note_view.dart';

class HomeScreenMoreView extends StatefulWidget {
  const HomeScreenMoreView({super.key});

  @override
  State<HomeScreenMoreView> createState() => _HomeScreenMoreViewState();
}

class _HomeScreenMoreViewState extends State<HomeScreenMoreView> {
  Widget tileView(Function()? onTap, SvgPicture icon, String text) {
    return InkWell(
      overlayColor:
          WidgetStatePropertyAll(AppColors.grey616161.withOpacity(0.02)),
      onTap: onTap,
      child: Container(
        height: 60.h,
        width: Get.width,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30.r,
              backgroundColor: AppColors.white,
              child: icon,
            ),
            Gap(20.w),
            Text(
              text,
              style: TextStyles.medium(16.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardView(Function()? onTap, SvgPicture icon, String text) {
    return InkWell(
      overlayColor:
          WidgetStatePropertyAll(AppColors.grey616161.withOpacity(0.02)),
      onTap: onTap,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            CircleAvatar(
              radius: 30.r,
              backgroundColor: AppColors.white,
              child: icon,
            ),
            Gap(5.h),
            Text(
              text,
              style: TextStyles.semiBold(16.sp),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(builder: (controller) {
      return Column(
        children: [
          Gap(20.h),
          Expanded(
            child: SingleChildScrollView(
              // clipBehavior: Clip.none,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(15.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'Manage ',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(15.h),
                  (controller.tileTypeMoreMenuSelected)
                      ? Row(
                          children: [
                            cardView(() {
                              Get.toNamed(Routes.CLIENT_PAGE);
                            },
                                Assets.icons.client.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Client'),
                            Gap(10.w),
                            cardView(() {
                              Get.toNamed(Routes.SUPPLIER_PAGE);
                            },
                                Assets.icons.supplier.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Supplier'),
                            Gap(10.w),
                            cardView(() {
                              // appController.getAllProductsOfCurrentBusiness('');
                              Get.toNamed(Routes.INVENTORY_PAGE,
                                  arguments: 'Inventory');
                            },
                                Assets.icons.inventory.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Inventory'),
                          ],
                        )
                      : Column(
                          children: [
                            tileView(() {
                              Get.toNamed(Routes.CLIENT_PAGE);
                            },
                                Assets.icons.client.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Client'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.SUPPLIER_PAGE);
                            },
                                Assets.icons.supplier.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Supplier'),
                            Gap(10.h),
                            tileView(() {
                              // appController.getAllProductsOfCurrentBusiness('');
                              Get.toNamed(Routes.INVENTORY_PAGE,
                                  arguments: 'Inventory');
                            },
                                Assets.icons.inventory.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Inventory'),
                          ],
                        ),
                  Gap(25.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'ITEMS',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(25.h),
                  (controller.tileTypeMoreMenuSelected)
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            cardView(() {
                              Get.toNamed(
                                Routes.EXPENSE_PAGE,
                              );
                            },
                                Assets.icons.expense.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Expense'),
                            Gap(10.h),
                            cardView(() {
                              Get.toNamed(Routes.PURCHASE_LIST_PAGE);
                            },
                                Assets.icons.purchaseList.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Item List'),
                            Gap(10.h),
                            cardView(() async {
                              controller.getAllBusinessDeliveryNote();
                              await Get.to(() => const DeliveryNoteView());
                            },
                                Assets.icons.deliveryNote.svg(
                                    height: 35.h,
                                    width: 35.w,
                                    colorFilter: ColorFilter.mode(
                                      AppColors().dynamicThemeColor,
                                      BlendMode.srcIn,
                                    )),
                                'Delivery \nNote'),
                            Gap(10.h),
                            cardView(() {
                              Get.to(() => const QuickReportMainScreen());
                            },
                                Assets.icons.posBill.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'POS')
                          ],
                        )
                      : Column(
                          children: [
                            tileView(() {
                              Get.toNamed(
                                Routes.EXPENSE_PAGE,
                              );
                            },
                                Assets.icons.posBill.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Expense'),
                            Gap(10.h),
                            tileView(() {
                              appController.getAllProductsOfCurrentBusiness('');
                              Get.toNamed(Routes.PURCHASE_LIST_PAGE);
                            },
                                Assets.icons.purchaseList.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Item List')
                          ],
                        ),
                  Gap(25.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'PURCHASES',
                      style: TextStyles.semiBold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(25.h),
                  (controller.tileTypeMoreMenuSelected)
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            cardView(() {
                              Get.toNamed(
                                Routes.CREATE_PURCHASE_RECORD_PAGE,
                                arguments: [null, false],
                              );
                            },
                                Assets.icons.purchaseOrder.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Purchase \nOrder'),
                            cardView(() {
                              Get.toNamed(Routes.PURCHASE_RETURN_PAGE);
                            },
                                Assets.icons.purchaseReturn.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Purchase \nReturn'),
                            cardView(() {
                              Get.toNamed(Routes.PAYMENT_OUT);
                            },
                                Assets.icons.paymentOut.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Payment \nOut'),
                          ],
                        )
                      : Column(
                          children: [
                            tileView(() {
                              Get.toNamed(
                                Routes.CREATE_PURCHASE_RECORD_PAGE,
                                arguments: [null, false],
                              );
                            },
                                Assets.icons.purchaseOrder.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Purchase Order'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.PAYMENT_OUT);
                            },
                                Assets.icons.paymentOut.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Payment Out'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.PURCHASE_RETURN_PAGE);
                            },
                                Assets.icons.purchaseReturn.svg(
                                    colorFilter: ColorFilter.mode(
                                  AppColors().dynamicThemeColor,
                                  BlendMode.srcIn,
                                )),
                                'Purchase Return'),
                            Gap(10.h),
                          ],
                        ),
                  // Gap(25.h),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                  //   child: Text(
                  //     'SALES',
                  //     style: TextStyles.semiBold(16.sp,
                  //         fontColor: AppColors.grey929da9),
                  //   ),
                  // ),
                  // Gap(25.h),
                  // (controller.tileTypeMoreMenuSelected)
                  //     ? Row(
                  //         mainAxisAlignment: MainAxisAlignment.start,
                  //         children: [
                  //           cardView(
                  //             () {
                  //               Get.toNamed(Routes.SALES_RETURN_PAGE);
                  //             },
                  //             Assets.icons.salesReturn.svg(
                  //               colorFilter: ColorFilter.mode(
                  //                 AppColors().dynamicThemeColor,
                  //                 BlendMode.srcIn,
                  //               ),
                  //             ),
                  //             'Sales \nReturn',
                  //           ),
                  //         ],
                  //       )
                  //     : Column(
                  //         children: [
                  //           tileView(
                  //             () {
                  //               Get.toNamed(Routes.SALES_RETURN_PAGE);
                  //             },
                  //             Assets.icons.salesReturn.svg(
                  //               colorFilter: ColorFilter.mode(
                  //                 AppColors().dynamicThemeColor,
                  //                 BlendMode.srcIn,
                  //               ),
                  //             ),
                  //             'Sales Return',
                  //           ),
                  //         ],
                  //       ),
                  // Gap(25.h),
                  /*    Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'REPORTS',
                      style: TextStyles.bold(16.sp,
                          fontColor: AppColors.grey929da9),
                    ),
                  ),
                  Gap(20.h),
                  (controller.tileTypeMoreMenuSelected)
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  cardView(() {
                                    Get.toNamed(Routes.SALES_REPORT_PAGE);
                                  }, Assets.icons.salesReport.svg(),
                                      'Sales \nReport'),
                                  cardView(() {
                                    Get.toNamed(Routes.PAYMENT_REPORT_PAGE);
                                  }, Assets.icons.paymentReport.svg(),
                                      'Payment \nReport'),
                                  cardView(() {
                                    Get.toNamed(Routes.CLIENT_REPORT_PAGE);
                                  }, Assets.icons.clientReport.svg(),
                                      'Client \nReport'),
                                  cardView(() {
                                    Get.toNamed(Routes.ITEMS_REPORT_PAGE);
                                  }, Assets.icons.itemReport.svg(),
                                      'Items \nReport'),
                                ],
                              ),
                              Gap(20.h),
                              Row(
                                children: [
                                  cardView(() {
                                    Get.toNamed(Routes.LOSS_REPORT_PAGE);
                                  }, Assets.icons.lossReeport.svg(),
                                      'Loss \nReport'),
                                  Gap(20.w),
                                  cardView(() {
                                    Get.toNamed(Routes.GST_REPORT_PAGE);
                                  }, Assets.icons.gstReport.svg(),
                                      'GST \nReport'),
                                  Gap(20.w),
                                  cardView(() {
                                    Get.toNamed(Routes.INVENTORY_REPORT_SCREEN);
                                  }, Assets.icons.inventoryReport.svg(),
                                      'Inventory \nReport'),
                                  Gap(20.w),
                                  // cardView(() {
                                  //   Get.toNamed(Routes.ITEMS_REPORT_PAGE);
                                  // }, Assets.icons.itemReport.svg(), 'Items \nReport'),
                                ],
                              ),
                            ],
                          ),
                        )
                      : Column(
                          children: [
                            tileView(() {
                              Get.toNamed(Routes.SALES_REPORT_PAGE);
                            }, Assets.icons.salesReport.svg(), 'Sales Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.PAYMENT_REPORT_PAGE);
                            }, Assets.icons.paymentReport.svg(),
                                'Payment Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.CLIENT_REPORT_PAGE);
                            }, Assets.icons.clientReport.svg(),
                                'Client Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.ITEMS_REPORT_PAGE);
                            }, Assets.icons.itemReport.svg(), 'Items Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.LOSS_REPORT_PAGE);
                            }, Assets.icons.lossReeport.svg(), 'Loss Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.GST_REPORT_PAGE);
                            }, Assets.icons.gstReport.svg(), 'GST Report'),
                            Gap(10.h),
                            tileView(() {
                              Get.toNamed(Routes.INVENTORY_REPORT_SCREEN);
                            }, Assets.icons.inventoryReport.svg(),
                                'Inventory Report'),
                          ],
                        ),
                  Gap(20.h)*/
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
