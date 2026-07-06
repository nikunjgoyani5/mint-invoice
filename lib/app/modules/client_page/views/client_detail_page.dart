import 'dart:ui';

import '../../../../exports.dart';
import '../../../../main.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../data/models/client_detail_model.dart';
import '../../../data/models/ledger_data_model.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/common_delete_warning_bottomsheet.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../../theme/common_widget/guest_alert_dailoge.dart';
import '../../../theme/common_widget/status_label.dart';
import '../../../utils/file_store_local_storage_utils.dart';
import '../../new_iap_screen/views/send_invoice_iap_screen.dart';
import '../controllers/client_page_controller.dart';
import 'create_client_page.dart';
import 'record_payment_screen.dart';

class ClientDetailPage extends StatefulWidget {
  final String clientId;
  final BusinessClient client;

  const ClientDetailPage(
      {super.key, required this.clientId, required this.client});

  @override
  State<ClientDetailPage> createState() => _ClientDetailPageState();
}

class _ClientDetailPageState extends State<ClientDetailPage>
    with TickerProviderStateMixin {
  ClientPageController controller = Get.find();

  @override
  void initState() {
    controller.getClientDetail(id: widget.clientId);
    controller.tabController =
        TabController(length: 3, vsync: this, initialIndex: 0);
    super.initState();
  }

  @override
  void dispose() {
    controller.clientDetail = null;
    controller.ledgerList = null;
    controller.tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(Get.context!, isDismissible: true);

    return GetBuilder<ClientPageController>(builder: (ctrl) {
      return Scaffold(
        backgroundColor: AppColors.webBg,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: InkWell(
            onTap: () {
              ctrl.selectedType = 0;
              Get.back();
            },
            child: Center(child: Assets.icons.backArrow.svg()),
          ),
          title: Text(
            'Client Detail',
            style: TextStyles.semiBold(
              20.sp,
              fontColor: AppColors.blueShade2nd,
            ),
          ),
          actions: [
            InkWell(
              onTap: () {
                Get.to(
                  () => CreateClientPageView(
                    argData: widget.client,
                    isFromDetail: true,
                  ),
                );
              },
              child: Assets.icons.icClientEditProfile.svg(),
            ),
            InkWell(
                    onTap: () {
                      Get.bottomSheet(
                        CommonDeleteWarningBottomSheet(
                          onClose: () {
                            Get.back();
                          },
                          onCancel: () {
                            Get.back();
                          },
                          onDelete: () {
                            Get.back();
                            controller.deleteClient(
                              ctrl.clientDetail?.data?.client?.id ?? '',
                              pl,
                              isFromDetails: true,
                            );
                          },
                        ),
                      );
                    },
                    child: Assets.icons.icClientDelete.svg().paddingAll(16))
                .paddingOnly(right: 10),
          ],
        ),

        /// ##### ===== PAY OUT & PAY IN BUTTON ===== #####
        bottomNavigationBar: Stack(
          children: [
            Positioned.fill(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                      sigmaX: 5, sigmaY: 5), // Adjust the blur intensity
                  child: Container(
                    color: Colors.black
                        .withOpacity(0), // Transparent to show the blur
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: CommonButton(
                    color: AppColors.red,
                    radius: 40.r,
                    onPressed: () async {
                      HapticFeedback.vibrate();
                      Get.to(
                        () => const RecordPaymentScreen(type: 'Pay Out'),
                        transition: Transition.downToUp,
                      );
                    },
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Pay Out',
                          style: TextStyles.semiBold(17.sp,
                              fontColor: AppColors.white),
                        ),
                        Gap(10.w),
                        Assets.icons.icPayOut.svg(),
                      ],
                    ),
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: CommonButton(
                    color: AppColors().dynamicThemeColor,
                    radius: 40.r,
                    onPressed: () {
                      HapticFeedback.vibrate();
                      Get.to(
                        () => const RecordPaymentScreen(type: 'Pay In'),
                        transition: Transition.downToUp,
                      );
                    },
                    widget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Pay In',
                          style: TextStyles.semiBold(17.sp,
                              fontColor: AppColors.white),
                        ),
                        Gap(10.w),
                        Assets.icons.icPayIn.svg(),
                      ],
                    ),
                  ),
                ),
              ],
            ).paddingSymmetric(vertical: 15.h, horizontal: 25.w),
          ],
        ),
        body: (ctrl.clientDetail != null)
            ? /*SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 135.sp,
                      color: AppColors.blueShade2nd,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Center(
                              child: Container(
                                height: 3.h,
                                width: 30.w,
                                color: AppColors.white.withOpacity(.15),
                              ),
                            ),
                          ),
                          Gap(29.h),
                          ListTile(
                            leading: Container(
                              height: 50.sp,
                              width: 50.sp,
                              decoration: const BoxDecoration(
                                color: AppColors().dynamicThemeColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  controller.clientDetail!.data!.client!.name![0]
                                      .toUpperCase(),
                                  style: TextStyles.semiBold(
                                    18.sp,
                                    fontColor: AppColors.white,
                                  ),
                                ),
                              ),
                            ),
                            title: Text(
                              controller.clientDetail!.data!.client!.name!,
                              // model.name,
                            ),
                            titleTextStyle: TextStyles.bold(
                              20.sp,
                              fontColor: AppColors.white,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Balance:',
                                  style: TextStyles.semiBold(
                                    16.sp,
                                    fontColor: AppColors.white,
                                  ),
                                ),
                                Text(
                                  ' $${controller.clientDetail!.amounts!.invoiceTotal! + controller.clientDetail!.amounts!.estimateTotal! + controller.clientDetail!.amounts!.deliveryNoteTotal!}',
                                  style: TextStyles.semiBold(
                                    16.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: RichText(
                        text: TextSpan(
                          text: 'Invoice',
                          style: TextStyles.semiBold(16.sp,
                              fontColor: AppColors().dynamicThemeColor),
                          children: [
                            TextSpan(
                              text: ' Statics',
                              style: TextStyles.semiBold(16.sp,
                                  fontColor: AppColors.blueShade2nd),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(17.h),
                    SizedBox(
                      height: 138.h,
                      width: Get.width,
                      child: ListView(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.sp,
                              vertical: 5.sp,
                            ),
                            child: Container(
                              // height: 130.h,
                              width: 220.w,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 0,
                                      offset: Offset(0, 3)),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Gap(15.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 50.h,
                                          width: 50.w,
                                          decoration: const BoxDecoration(
                                            color: AppColors().dynamicThemeColor,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(10.h),
                                          child: Assets.icons.invoice.svg(),
                                        ),
                                        Gap(7.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$ ${controller.clientDetail!.amounts!.invoiceTotal}',
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor: AppColors.blueShade2nd,
                                              ),
                                            ),
                                            Text(
                                              'Total Invoice',
                                              style: TextStyles.semiBold(
                                                12.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Gap(24.h),
                                  const DottedLine(
                                    dashColor: AppColors.d9d9d9,
                                  ),
                                  Gap(13.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Text(
                                      'No of Invoice: ${controller.clientDetail!.totalCount!.invoices}',
                                      style: TextStyles.semiBold(
                                        14.sp,
                                        fontColor: AppColors.blueShade2nd,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.sp,
                              vertical: 5.sp,
                            ),
                            child: Container(
                              height: 135.h,
                              width: 220.w,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 0,
                                      offset: Offset(0, 3)),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Gap(15.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 50.h,
                                          width: 50.w,
                                          decoration: const BoxDecoration(
                                            color: AppColors().dynamicThemeColor,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(10.h),
                                          child: Assets.icons.estimate.svg(),
                                        ),
                                        Gap(7.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$ ${controller.clientDetail!.amounts!.estimateTotal}',
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor: AppColors.blueShade2nd,
                                              ),
                                            ),
                                            Text(
                                              'Total Estimate',
                                              style: TextStyles.semiBold(
                                                12.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Gap(24.h),
                                  const DottedLine(
                                    dashColor: AppColors.d9d9d9,
                                  ),
                                  Gap(13.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Text(
                                      'No of Estimate: ${controller.clientDetail!.totalCount!.estimates}',
                                      style: TextStyles.semiBold(
                                        14.sp,
                                        fontColor: AppColors.blueShade2nd,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.sp,
                              vertical: 5.sp,
                            ),
                            child: Container(
                              height: 135.h,
                              width: 220.w,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: const [
                                  BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 0,
                                      offset: Offset(0, 3)),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Gap(15.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 50.h,
                                          width: 50.w,
                                          decoration: const BoxDecoration(
                                            color: AppColors().dynamicThemeColor,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: EdgeInsets.all(10.h),
                                          child: Assets.icons.deliveryNote.svg(),
                                        ),
                                        Gap(7.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '$ ${controller.clientDetail!.amounts!.deliveryNoteTotal}',
                                              style: TextStyles.semiBold(
                                                18.sp,
                                                fontColor: AppColors.blueShade2nd,
                                              ),
                                            ),
                                            Text(
                                              'Total Delievery Note',
                                              style: TextStyles.semiBold(
                                                12.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  Gap(24.h),
                                  const DottedLine(
                                    dashColor: AppColors.d9d9d9,
                                  ),
                                  Gap(13.h),
                                  Padding(
                                    padding: EdgeInsets.only(left: 13.sp),
                                    child: Text(
                                      'No of Delievery Note: ${controller.clientDetail!.totalCount!.deliveryNotes}',
                                      style: TextStyles.semiBold(
                                        14.sp,
                                        fontColor: AppColors.blueShade2nd,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.sp),
                      child: Text(
                        'Overview',
                        style: TextStyles.semiBold(
                          16.sp,
                          fontColor: AppColors.blueShade2nd,
                        ),
                      ),
                    ),
                    Gap(16.h),
                    SizedBox(
                      height: 55.h,
                      width: Get.width,
                      child: GetBuilder<ClientPageController>(builder: (ctrl) {
                        return ListView.builder(
                          shrinkWrap: true,
                          itemCount: controller.overViewTypes.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            String title = controller.overViewTypes[index];
                            return Padding(
                              padding: EdgeInsets.all(7.sp),
                              child: GestureDetector(
                                onTap: () {
                                  controller.onTypeChanged(index);
                                },
                                child: Container(
                                  height: 30.h,
                                  width: 125.w,
                                  decoration: BoxDecoration(
                                    color: controller.selectedType == index
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.white,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Center(
                                    child: Text(
                                      title,
                                      style: TextStyles.medium(
                                        15.sp,
                                        fontColor: controller.selectedType == index
                                            ? AppColors.white
                                            : AppColors.blueShade2nd,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                    Gap(15.h),
                    GetBuilder<ClientPageController>(builder: (ctrl) {
                      return controller.selectedType == 0
                          ? (controller.clientDetail?.data?.invoices?.isNotEmpty ??
                                  false)
                              ? ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: controller
                                          .clientDetail?.data?.invoices?.length ??
                                      0,
                                  itemBuilder: (BuildContext context, int index) {
                                    Invoice data = controller
                                            .clientDetail?.data?.invoices?[index] ??
                                        Invoice();
                                    return Padding(
                                      padding: const EdgeInsets.all(10),
                                      child: Container(
                                        height: 132.h,
                                        width: Get.width,
                                        decoration: BoxDecoration(
                                          color: AppColors.white,
                                          borderRadius: BorderRadius.circular(8.r),
                                          boxShadow: const [
                                            BoxShadow(
                                                color: AppColors.tileBoxShadow,
                                                spreadRadius: 0,
                                                blurRadius: 0,
                                                offset: Offset(0, 3)),
                                          ],
                                        ),
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                left: 18.sp,
                                                top: 16.sp,
                                                right: 12.sp,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    controller.clientDetail?.data
                                                            ?.client?.name ??
                                                        '',
                                                    style: TextStyles.semiBold(
                                                      17.sp,
                                                      fontColor:
                                                          AppColors.blueShade2nd,
                                                    ),
                                                  ),
                                                  Text(
                                                    '$ ${data.total}',
                                                    style: TextStyles.semiBold(
                                                      17.sp,
                                                      fontColor: AppColors().dynamicThemeColor,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Gap(3.h),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                left: 18.sp,
                                                right: 12.sp,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      'Invoice Name : ${data.invoiceNumber}',
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyles.medium(
                                                        13.sp,
                                                        fontColor:
                                                            AppColors.grey929da9,
                                                      ),
                                                    ),
                                                  ),
                                                  Gap(3.sp),
                                                  Text.rich(
                                                    TextSpan(
                                                      text: 'Due Date: ',
                                                      style: TextStyles.semiBold(
                                                          13.sp,
                                                          fontColor:
                                                              AppColors().dynamicThemeColor),
                                                      children: [
                                                        TextSpan(
                                                          text: DateFormat(
                                                                  'd MMMM y')
                                                              .format(
                                                                  data.dueDate!),
                                                          style:
                                                              TextStyles.semiBold(
                                                            13.sp,
                                                            fontColor: AppColors
                                                                .grey929da9,
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Gap(15.h),
                                            const DottedLine(
                                              dashColor: AppColors.d9d9d9,
                                            ),
                                            Gap(17.h),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                left: 14.sp,
                                                right: 12.sp,
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    DateFormat('d MMMM y')
                                                        .format(data.issueDate!),
                                                    style: TextStyles.medium(
                                                      13.sp,
                                                      fontColor: AppColors.c666666,
                                                    ),
                                                  ),
                                                  Container(
                                                    height: 25.h,
                                                    padding: EdgeInsets.symmetric(
                                                        horizontal: 10.w),
                                                    decoration: BoxDecoration(
                                                        color: data.invoiceStatus ==
                                                                'Paid'
                                                            ? AppColors().dynamicThemeColor
                                                                .withOpacity(.15)
                                                            : AppColors.orange
                                                                .withOpacity(.15),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                5.r)),
                                                    child: Center(
                                                      child: Text(
                                                        data.invoiceStatus == 'Paid'
                                                            ? 'Paid'
                                                            : 'Unpaid',
                                                        style: TextStyles.semiBold(
                                                          14.sp,
                                                          fontColor:
                                                              data.invoiceStatus ==
                                                                      'Paid'
                                                                  ? AppColors().dynamicThemeColor
                                                                  : AppColors
                                                                      .orange,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Gap(5.h),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                )
                              : Center(
                                  heightFactor: 2.5.sp,
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 5.w),
                                    child: SizedBox(
                                      height: 200.h,
                                      child: Lottie.asset(
                                          'assets/animation/No_Data_Found.zip',
                                          fit: BoxFit.cover),
                                    ),
                                  ),
                                )
                          : controller.selectedType == 1
                              ? controller.clientDetail!.data!.estimates!.isNotEmpty
                                  ? ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: controller
                                          .clientDetail!.data!.estimates!.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        Estimate data = controller
                                            .clientDetail!.data!.estimates![index];
                                        return Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Container(
                                            height: 132.sp,
                                            width: Get.width,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.sp),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color: AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ],
                                            ),
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 18.sp,
                                                    top: 16.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        controller.clientDetail!
                                                            .data!.client!.name!,
                                                        style: TextStyles.semiBold(
                                                          17.sp,
                                                          fontColor: AppColors
                                                              .blueShade2nd,
                                                        ),
                                                      ),
                                                      Text(
                                                        '$ ${data.total}',
                                                        style: TextStyles.semiBold(
                                                          17.sp,
                                                          fontColor:
                                                              AppColors().dynamicThemeColor,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(3.h),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 18.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Estimate Number : ${data.estimateNumber}',
                                                          style: TextStyles.medium(
                                                            13.sp,
                                                            fontColor:
                                                                AppColors.c666666,
                                                          ),
                                                          maxLines: 1,
                                                          overflow:
                                                              TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Text.rich(
                                                        TextSpan(
                                                          text: 'Due Date: ',
                                                          style:
                                                              TextStyles.semiBold(
                                                                  13.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .green),
                                                          children: [
                                                            TextSpan(
                                                              text: DateFormat(
                                                                      'd MMMM y')
                                                                  .format(data
                                                                      .dueDate!),
                                                              style: TextStyles
                                                                  .semiBold(
                                                                13.sp,
                                                                fontColor: AppColors
                                                                    .grey929da9,
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(15.h),
                                                const DottedLine(
                                                  dashColor: AppColors.d9d9d9,
                                                ),
                                                Gap(17.h),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 14.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        DateFormat('d MMMM y')
                                                            .format(
                                                                data.issueDate!),
                                                        style: TextStyles.medium(
                                                          13.sp,
                                                          fontColor:
                                                              AppColors.c666666,
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 25.h,
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                                horizontal: 10.w),
                                                        decoration: BoxDecoration(
                                                            color:
                                                                data.estimateStatus ==
                                                                        'Checked'
                                                                    ? AppColors
                                                                        .green
                                                                        .withOpacity(
                                                                            .15)
                                                                    : AppColors
                                                                        .orange
                                                                        .withOpacity(
                                                                            .15),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(5.r)),
                                                        child: Center(
                                                          child: Text(
                                                            data.estimateStatus ==
                                                                    'Checked'
                                                                ? 'Checked'
                                                                : 'Unchecked',
                                                            style:
                                                                TextStyles.semiBold(
                                                              14.sp,
                                                              fontColor:
                                                                  data.estimateStatus ==
                                                                          'Checked'
                                                                      ? AppColors
                                                                          .green
                                                                      : AppColors
                                                                          .orange,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(5.h),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    )
                                  : Center(
                                      heightFactor: 2.5.sp,
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 5.w),
                                        child: SizedBox(
                                          height: 200.h,
                                          child: Lottie.asset(
                                              'assets/animation/No_Data_Found.zip',
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                                    )
                              : controller
                                      .clientDetail!.data!.deliveryNotes!.isNotEmpty
                                  ? ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: controller.clientDetail!.data!
                                          .deliveryNotes!.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        DeliveryNote data = controller.clientDetail!
                                            .data!.deliveryNotes![index];
                                        return Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Container(
                                            height: 132.sp,
                                            width: Get.width,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8.sp),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color: AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ],
                                            ),
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 18.sp,
                                                    top: 16.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        controller.clientDetail!
                                                            .data!.client!.name!,
                                                        style: TextStyles.semiBold(
                                                          17.sp,
                                                          fontColor: AppColors
                                                              .blueShade2nd,
                                                        ),
                                                      ),
                                                      Text(
                                                        '$ ${data.total}',
                                                        style: TextStyles.semiBold(
                                                          17.sp,
                                                          fontColor:
                                                              AppColors().dynamicThemeColor,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(3.h),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 18.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'Delievery Number : ${data.deliveryNumber}',
                                                        style: TextStyles.medium(
                                                          13.sp,
                                                          fontColor:
                                                              AppColors.c666666,
                                                        ),
                                                      ),
                                                      Text.rich(
                                                        TextSpan(
                                                          text: 'Due Date: ',
                                                          style:
                                                              TextStyles.semiBold(
                                                                  13.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .green),
                                                          children: [
                                                            TextSpan(
                                                              text: DateFormat(
                                                                      'd MMMM y')
                                                                  .format(data
                                                                      .deliveryDate!),
                                                              style: TextStyles
                                                                  .semiBold(
                                                                13.sp,
                                                                fontColor: AppColors
                                                                    .grey929da9,
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(15.h),
                                                const DottedLine(
                                                  dashColor: AppColors.d9d9d9,
                                                ),
                                                Gap(17.h),
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    left: 14.sp,
                                                    right: 12.sp,
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        DateFormat('d MMMM y')
                                                            .format(
                                                                data.issueDate!),
                                                        style: TextStyles.medium(
                                                          13.sp,
                                                          fontColor:
                                                              AppColors.c666666,
                                                        ),
                                                      ),
                                                      if (data.delieveryStatus ==
                                                          'Delivered')
                                                        Container(
                                                          alignment:
                                                              Alignment.center,
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                  horizontal: 10.w),
                                                          height: 25.h,
                                                          decoration: BoxDecoration(
                                                              color: AppColors().dynamicThemeColor
                                                                  .withOpacity(.15),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5.r)),
                                                          child: Text(
                                                            'Delivered',
                                                            style:
                                                                TextStyles.semiBold(
                                                                    14.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .green),
                                                          ),
                                                        )
                                                    ],
                                                  ),
                                                ),
                                                Gap(5.h),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    )
                                  : Center(
                                      heightFactor: 2.5.sp,
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 5.w),
                                        child: SizedBox(
                                          height: 200.h,
                                          child: Lottie.asset(
                                              'assets/animation/No_Data_Found.zip',
                                              fit: BoxFit.cover),
                                        ),
                                      ),
                                    );
                    }),
                  ],
                ),
              )*/
            DefaultTabController(
                length: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 25.w),
                      color: AppColors.white,
                      child: ListTile(
                        leading: Container(
                          height: 50.sp,
                          width: 50.sp,
                          decoration: BoxDecoration(
                            color: getRandomColor(),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              (ctrl.clientDetail?.data?.client?.name ?? '')[0]
                                  .toUpperCase(),
                              style: TextStyles.semiBold(
                                22.sp,
                                fontColor: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ctrl.clientDetail?.data?.client?.name ?? '',
                              style: TextStyles.semiBold(
                                18.sp,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              // model.name,
                            ),
                            Text(
                              'Total : ${appController.currencySymbolOnly} ${moneyFormatter((ctrl.ledgerList?.totalAmount) ?? 0.0)}',
                              // 'Total : ${appController.currencySymbolOnly} ${(ctrl.ledgerList?.totalAmount?.toStringAsFixed(2)) ?? '0.0'}',
                              style: TextStyles.semiBold(
                                16.sp,
                              ),
                            ),
                          ],
                        ),
                        titleTextStyle: TextStyles.semiBold(
                          20.sp,
                        ),
                      ),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.tileBoxShadow,
                            spreadRadius: 0,
                            blurRadius: 1,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TabBar(
                        controller: controller.tabController,
                        labelColor: AppColors().dynamicThemeColor,
                        indicatorColor: AppColors().dynamicThemeColor,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelPadding: EdgeInsets.only(bottom: 11.sp, top: 5.sp),
                        onTap: (value) {
                          // ctrl.selectedTab = value;
                          ctrl.update();
                        },
                        dividerColor: AppColors.transparent,
                        tabs: [
                          Text(
                            'Details',
                            style: TextStyles.medium(18.sp,
                                fontColor: /*ctrl.selectedTab*/
                                    ctrl.tabController.index == 0
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.grey929da9),
                          ),
                          Text(
                            'Ledger',
                            style: TextStyles.medium(18.sp,
                                fontColor: /* ctrl.selectedTab */
                                    ctrl.tabController.index == 1
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.grey929da9),
                          ),
                          Text(
                            'Transactions',
                            style: TextStyles.medium(18.sp,
                                fontColor: /*ctrl.selectedTab*/
                                    ctrl.tabController.index == 2
                                        ? AppColors().dynamicThemeColor
                                        : AppColors.grey929da9),
                          ),
                        ],
                      ),
                    ),
                    Gap(4.h),
                    Expanded(
                      child: TabBarView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: controller.tabController,
                        children: [
                          /// ########## DETAILS TAB VIEW ##########
                          ListView(
                            children: [
                              // Gap(10.h),
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Client Info',
                                      style: TextStyles.semiBold(18.sp),
                                    ),
                                    Gap(25.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            if (ctrl.clientDetail?.data?.client
                                                    ?.mobileNumber !=
                                                null) {
                                              ctrl.redirectToWhatsApp(
                                                  ctrl
                                                          .clientDetail
                                                          ?.data
                                                          ?.client
                                                          ?.mobileNumber ??
                                                      '8141937032',
                                                  'Hello');
                                            } else {
                                              appController.showToast(
                                                  'Mobile number not found.');
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child: Assets
                                                      .icons.icClientWhatsapp
                                                      .svg()),
                                              Gap(10.h),
                                              Text(
                                                'Whatsapp',
                                                style:
                                                    TextStyles.regular(14.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (ctrl.clientDetail?.data?.client
                                                    ?.mobileNumber !=
                                                null) {
                                              ctrl.redirectToCall((ctrl
                                                          .clientDetail
                                                          ?.data
                                                          ?.client
                                                          ?.phoneCode !=
                                                      null)
                                                  ? '+${ctrl.clientDetail?.data?.client?.phoneCode} ${ctrl.clientDetail?.data?.client?.mobileNumber}'
                                                  : '${ctrl.clientDetail?.data?.client?.mobileNumber}');
                                            } else {
                                              appController.showToast(
                                                  'Mobile number not found.');
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child: Assets
                                                      .icons.icClientCall
                                                      .svg()),
                                              Gap(10.h),
                                              Text(
                                                'Call',
                                                style:
                                                    TextStyles.regular(14.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (ctrl.clientDetail?.data?.client
                                                    ?.email !=
                                                null) {
                                              ctrl.redirectToEmail(
                                                  ctrl.clientDetail?.data
                                                          ?.client?.email ??
                                                      'tesst@gmail.com',
                                                  'Payment');
                                            } else {
                                              appController.showToast(
                                                  'Email address not found.');
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child: Assets
                                                      .icons.icClientEmal
                                                      .svg()),
                                              Gap(10.h),
                                              Text(
                                                'Mail',
                                                style:
                                                    TextStyles.regular(14.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            ctrl.shareText(
                                                'Name: ${ctrl.clientDetail?.data?.client?.name ?? ''} '
                                                '\n Phone: +${ctrl.clientDetail?.data?.client?.phoneCode ?? ''}${ctrl.clientDetail?.data?.client?.mobileNumber ?? ''} '
                                                '\n Email: ${ctrl.clientDetail?.data?.client?.email ?? ''}');
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child: Assets
                                                      .icons.icClientShare
                                                      .svg()),
                                              Gap(10.h),
                                              Text(
                                                'Share',
                                                style:
                                                    TextStyles.regular(14.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Gap(15.h),
                                  ],
                                ),
                              ),
                              Gap(10.h),
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Contact',
                                      style: TextStyles.semiBold(18.sp),
                                    ),
                                    Gap(15.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Contact Number ',
                                                style: TextStyles.medium(14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              /*    Text(
                                                ctrl.clientDetail?.data?.client
                                                            ?.mobileNumber !=
                                                        null
                                                    ? '+${ctrl.clientDetail?.data?.client?.phoneCode} ${ctrl.clientDetail?.data?.client?.mobileNumber}'
                                                    : '--',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),*/
                                              Text(
                                                (ctrl.clientDetail?.data?.client
                                                                ?.mobileNumber !=
                                                            null &&
                                                        ctrl
                                                                .clientDetail
                                                                ?.data
                                                                ?.client
                                                                ?.mobileNumber !=
                                                            '')
                                                    ? '${ctrl.clientDetail?.data?.client?.mobileNumber}'
                                                    : '--',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Gap(40.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Email Address',
                                                style: TextStyles.medium(15.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              Text(
                                                (ctrl.clientDetail?.data?.client
                                                                ?.email !=
                                                            null &&
                                                        ctrl
                                                                .clientDetail
                                                                ?.data
                                                                ?.client
                                                                ?.email !=
                                                            '')
                                                    ? '${ctrl.clientDetail?.data?.client?.email}'
                                                    : '--',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Gap(15.h),
                                  ],
                                ),
                              ),
                              Gap(10.h),
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'GST Number',
                                      style: TextStyles.semiBold(18.sp),
                                    ),
                                    Gap(15.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'GST Registration Type',
                                                style: TextStyles.semiBold(
                                                    14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              Text(
                                                (ctrl.clientDetail?.data?.client
                                                            ?.gstNumber !=
                                                        null)
                                                    ? 'Registered'
                                                    : 'Unavailable',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Gap(40.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'GSTIN',
                                                style: TextStyles.medium(14.sp,
                                                    fontColor:
                                                        AppColors.grey929da9),
                                              ),
                                              Text(
                                                '${ctrl.clientDetail?.data?.client?.gstNumber ?? '--'} ',
                                                style: TextStyles.semiBold(
                                                    16.sp,
                                                    fontColor: AppColors
                                                        .invoiceThemeBlueShade),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Gap(15.h),
                                  ],
                                ),
                              ),
                              Gap(10.h),
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Address',
                                      style: TextStyles.semiBold(18.sp),
                                    ),
                                    Gap(15.h),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Billing Address',
                                          style: TextStyles.medium(14.sp,
                                              fontColor: AppColors.grey929da9),
                                        ),
                                        Text(
                                          ctrl.clientDetail?.data?.client
                                                      ?.address !=
                                                  null
                                              ? ctrl.clientDetail?.data?.client!
                                                      .address?.street ??
                                                  ''
                                              : '--',
                                          style: TextStyles.semiBold(16.sp),
                                        ),
                                        (ctrl.clientDetail?.data?.client
                                                        ?.address!.postalCode !=
                                                    null &&
                                                ctrl.clientDetail?.data?.client
                                                        ?.address!.postalCode !=
                                                    '')
                                            ? Text(
                                                '${ctrl.clientDetail?.data?.client!.address?.postalCode}',
                                                style:
                                                    TextStyles.semiBold(16.sp),
                                              )
                                            : const SizedBox.shrink(),
                                        (ctrl.clientDetail?.data?.client
                                                    ?.address !=
                                                null)
                                            ? Row(
                                                children: [
                                                  (ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .city !=
                                                              null &&
                                                          ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .city !=
                                                              '')
                                                      ? Text(
                                                          '${ctrl.clientDetail?.data?.client!.address?.city} ',
                                                          style: TextStyles
                                                              .semiBold(16.sp),
                                                        )
                                                      : const SizedBox.shrink(),
                                                  (ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .state !=
                                                              null &&
                                                          ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .state !=
                                                              '')
                                                      ? Text(
                                                          '${ctrl.clientDetail?.data?.client!.address?.state} ',
                                                          style: TextStyles
                                                              .semiBold(16.sp),
                                                        )
                                                      : const SizedBox.shrink(),
                                                  (ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .country !=
                                                              null &&
                                                          ctrl
                                                                  .clientDetail
                                                                  ?.data
                                                                  ?.client
                                                                  ?.address!
                                                                  .country !=
                                                              '')
                                                      ? Text(
                                                          '${ctrl.clientDetail?.data?.client!.address?.state} ',
                                                          style: TextStyles
                                                              .semiBold(16.sp),
                                                        )
                                                      : const SizedBox.shrink(),
                                                ],
                                              )
                                            : const SizedBox.shrink(),
                                      ],
                                    ),
                                    Gap(15.h),
                                  ],
                                ),
                              )
                            ],
                          ),

                          /// ########## LEDGER TAB VIEW ##########

                          Column(
                            children: [
                              Container(
                                width: Get.width,
                                padding: EdgeInsets.all(16.sp),
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 2,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                      'Due Balance On ${DateFormat('dd-MM-yyyy').format(DateTime.now())}',
                                      style: TextStyles.semiBold(18.sp),
                                    )),
                                    const Gap(10),
                                    Text(
                                      '${appController.currencySymbolOnly} ${moneyFormatter((ctrl.ledgerList?.totalAmount) ?? 0.0)}',
                                      // '${appController.currencySymbolOnly} ${(ctrl.ledgerList?.totalAmount?.toStringAsFixed(2)) ?? '0.0'}',
                                      style: TextStyles.semiBold(
                                        18.sp,
                                        fontColor: ((ctrl
                                                            .clientDetail
                                                            ?.data
                                                            ?.client
                                                            ?.dueAmount ??
                                                        0)
                                                    .toString()[0] ==
                                                '-')
                                            ? AppColors.red
                                            : AppColors().dynamicThemeColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Gap(6.h),
                              Expanded(
                                child: GetBuilder<ClientPageController>(
                                    builder: (ctrl) {
                                  if (ctrl.isLedgerLoading == true) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  } else if (ctrl.ledgerList != null &&
                                      ctrl.ledgerList!.data!.isNotEmpty) {
                                    return ListView.separated(
                                      shrinkWrap: true,
                                      itemCount:
                                          ctrl.ledgerList?.data?.length ?? 0,
                                      separatorBuilder:
                                          (BuildContext context, int index) =>
                                              Gap(14.h),
                                      padding: EdgeInsets.only(
                                        left: 10.w,
                                        right: 10.w,
                                        top: 10.w,
                                      ),
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        LedgerData data =
                                            ctrl.ledgerList?.data?[index] ??
                                                LedgerData();
                                        String templateUrl =
                                            // 'https://guardianshot.blr1.cdn.digitaloceanspaces.com/billme/5aed1707-b2c0-448f-badf-a2b28a770a10.pdf';
                                            data.templateUrl ?? '';
                                        return GestureDetector(
                                          child: Container(
                                            width: Get.width,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              boxShadow: const [
                                                BoxShadow(
                                                    color:
                                                        AppColors.tileBoxShadow,
                                                    spreadRadius: 0,
                                                    blurRadius: 0,
                                                    offset: Offset(0, 3)),
                                              ],
                                            ),
                                            child: Stack(
                                              children: [
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Container(
                                                    height: 26.h,
                                                    constraints: BoxConstraints(
                                                      minWidth: 78.w,
                                                      maxWidth: 250.w,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .grey929da9
                                                          .withOpacity(0.2),
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        bottomLeft:
                                                            Radius.circular(
                                                                6.r),
                                                        topRight:
                                                            Radius.circular(
                                                                6.r),
                                                      ),
                                                    ),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 10.w),
                                                    child: Text(
                                                      '${appController.currencySymbolOnly} ${moneyFormatter((ctrl.ledgerList?.data?[index].dueAmount) ?? 0.0)}',
                                                      // '${appController.currencySymbolOnly} ${(ctrl.ledgerList?.data?[index].dueAmount?.toStringAsFixed(2)) ?? 0.0}',
                                                      style: TextStyles.semiBold(
                                                          16.sp,
                                                          fontColor: AppColors
                                                              .grey929da9),
                                                    ),
                                                  ),
                                                ),
                                                Column(
                                                  children: [
                                                    Gap(10.h),
                                                    InkWell(
                                                      onTap: () {
                                                        // Navigator.push(
                                                        //   context,
                                                        //   MaterialPageRoute(
                                                        //     builder: (context) =>
                                                        //         CommonPreviewUpdateDeleteView(
                                                        //           pageType: 'Invoice',
                                                        //           issuedate:
                                                        //           invoiceData.issueDate ??
                                                        //               DateTime.now(),
                                                        //           dueDate: invoiceData.dueDate ??
                                                        //               DateTime.now(),
                                                        //           typeNumber:
                                                        //           invoiceData.invoiceNumber ??
                                                        //               '',
                                                        //           status:
                                                        //           invoiceData.invoiceStatus ??
                                                        //               '',
                                                        //           clientName:
                                                        //           invoiceData.client?.name ??
                                                        //               '',
                                                        //           totalAmount: invoiceData.total
                                                        //               ?.toString() ??
                                                        //               '',
                                                        //           typesData: invoiceData,
                                                        //         ),
                                                        //   ),
                                                        // );
                                                      },
                                                      onLongPress: () {
                                                        // Get.bottomSheet(
                                                        //   ActionSheet(
                                                        //     type: type,
                                                        //     id: invoiceData.id ?? '',
                                                        //     status:
                                                        //     invoiceData.invoiceStatus ?? '',
                                                        //     data: invoiceData,
                                                        //     invoiceData: invoiceData,
                                                        //   ),
                                                        //   isScrollControlled: true,
                                                        // );
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        8) +
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 8),
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  (data.type?.toLowerCase() ==
                                                                          'payment in')
                                                                      ? 'Payment In: ${data.index}'
                                                                      : 'Payment Out: ${data.index}',
                                                                  style: TextStyles
                                                                      .semiBold(
                                                                    18.sp,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  '${appController.currencySymbolOnly} ${moneyFormatter(data.amount ?? '0.0')}',
                                                                  // '${appController.currencySymbolOnly} ${data.amount?.toStringAsFixed(2) ?? '0.0'}',
                                                                  style: TextStyles
                                                                      .semiBold(
                                                                    18.sp,
                                                                    fontColor: (data.type?.toLowerCase() ==
                                                                            'payment in')
                                                                        ? AppColors
                                                                            .green
                                                                        : AppColors
                                                                            .red,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const Gap(3),
                                                            Align(
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child: Visibility(
                                                                visible:
                                                                    data.invoice !=
                                                                        null,
                                                                child: Text(
                                                                  data.invoice
                                                                          ?.invoiceNumber ??
                                                                      '',
                                                                  style: TextStyles
                                                                      .regular(
                                                                    16.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .black,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            const Gap(3),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  DateFormat(
                                                                          'd MMM y')
                                                                      .format(
                                                                    data.createdAt ??
                                                                        DateTime
                                                                            .now(),
                                                                  ),
                                                                  style:
                                                                      TextStyles
                                                                          .medium(
                                                                    14.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .c545454,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const Gap(5),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const Separator(
                                                      color: AppColors.d9d9d9,
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16,
                                                          vertical: 5),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              ((data.type?.toLowerCase() ==
                                                                          'payment in') ||
                                                                      (data.type
                                                                              ?.toLowerCase() ==
                                                                          'paid'))
                                                                  ? greenLabel(
                                                                      label: data
                                                                              .type ??
                                                                          'Payment In')
                                                                  : redLabel(
                                                                      label: data
                                                                              .type ??
                                                                          'Payment Out'),
                                                            ],
                                                          ),
                                                          Row(
                                                            children: [
                                                              InkWell(
                                                                  onTap: () {
                                                                    if (templateUrl
                                                                        .isNotEmpty) {
                                                                      if (appController
                                                                          .isUserGuest) {
                                                                        showGuestAlertDailoge();
                                                                      } else if (StorageService
                                                                              .getWithoutIAPUsingFeatureCount() <
                                                                          appController
                                                                              .withoutIAPUsingFeatureCount) {
                                                                        FileStoreLocalStorageUtils.shareReport(
                                                                            context,
                                                                            templateUrl,
                                                                            pl,
                                                                            'Share');
                                                                        appController
                                                                            .updateUserWithoutUsingIAPFeatureCount();
                                                                      } else if (isFree) {
                                                                        if (Platform
                                                                            .isIOS) {
                                                                          FileStoreLocalStorageUtils.shareReport(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                              'Share');
                                                                        } else {
                                                                          FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                              context,
                                                                              templateUrl,
                                                                              pl);
                                                                        }
                                                                      } else {
                                                                        if (subActive ??
                                                                            false) {
                                                                          if (Platform
                                                                              .isIOS) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                          }
                                                                        } else {
                                                                          Get.to(() =>
                                                                              const SendInvoiceIapScreen(
                                                                                page: 'Send',
                                                                              ));
                                                                        }
                                                                      }
                                                                    } else {
                                                                      showSnackBar(
                                                                        title:
                                                                            'Client',
                                                                        message:
                                                                            'No Template Found',
                                                                        bgColor:
                                                                            AppColors.red,
                                                                      );
                                                                    }
                                                                  },
                                                                  child: Assets
                                                                      .icons
                                                                      .icWhatsappGray
                                                                      .svg(
                                                                          height:
                                                                              18,
                                                                          width:
                                                                              18)
                                                                      .paddingAll(
                                                                          7)),
                                                              Gap(5.h),
                                                              InkWell(
                                                                  onTap: () {
                                                                    if (templateUrl
                                                                        .isNotEmpty) {
                                                                      if (appController
                                                                          .isUserGuest) {
                                                                        showGuestAlertDailoge();
                                                                      } else if (StorageService
                                                                              .getWithoutIAPUsingFeatureCount() <
                                                                          appController
                                                                              .withoutIAPUsingFeatureCount) {
                                                                        FileStoreLocalStorageUtils.shareReport(
                                                                            context,
                                                                            templateUrl,
                                                                            pl,
                                                                            'Share');
                                                                        appController
                                                                            .updateUserWithoutUsingIAPFeatureCount();
                                                                      } else if (isFree) {
                                                                        FileStoreLocalStorageUtils.shareReport(
                                                                            context,
                                                                            templateUrl,
                                                                            pl,
                                                                            'Share');
                                                                      } else {
                                                                        if (subActive ??
                                                                            false) {
                                                                          FileStoreLocalStorageUtils.shareReport(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                              'Share');
                                                                        } else {
                                                                          Get.to(() =>
                                                                              const SendInvoiceIapScreen(
                                                                                page: 'Send',
                                                                              ));
                                                                        }
                                                                      }
                                                                    } else {
                                                                      showSnackBar(
                                                                        title:
                                                                            'Client',
                                                                        message:
                                                                            'No Template Found',
                                                                        bgColor:
                                                                            AppColors.red,
                                                                      );
                                                                    }
                                                                  },
                                                                  child: Assets
                                                                      .icons
                                                                      .icShareGray
                                                                      .svg(
                                                                          height:
                                                                              18,
                                                                          width:
                                                                              18)
                                                                      .paddingAll(
                                                                          7)),
                                                              Gap(5.h),
                                                              InkWell(
                                                                  onTap: () {
                                                                    if (templateUrl
                                                                        .isNotEmpty) {
                                                                      if (appController
                                                                          .isUserGuest) {
                                                                        showGuestAlertDailoge();
                                                                      } else if (StorageService
                                                                              .getWithoutIAPUsingFeatureCount() <
                                                                          appController
                                                                              .withoutIAPUsingFeatureCount) {
                                                                        FileStoreLocalStorageUtils.printPdf(
                                                                            context:
                                                                                context,
                                                                            reportURL:
                                                                                templateUrl,
                                                                            btnType:
                                                                                'Share',
                                                                            pl: pl);
                                                                        appController
                                                                            .updateUserWithoutUsingIAPFeatureCount();
                                                                      } else if (isFree) {
                                                                        FileStoreLocalStorageUtils.printPdf(
                                                                            context:
                                                                                context,
                                                                            reportURL:
                                                                                templateUrl,
                                                                            btnType:
                                                                                'Share',
                                                                            pl: pl);
                                                                      } else {
                                                                        if (subActive ??
                                                                            false) {
                                                                          FileStoreLocalStorageUtils.printPdf(
                                                                              context: context,
                                                                              reportURL: templateUrl,
                                                                              btnType: 'Share',
                                                                              pl: pl);
                                                                        } else {
                                                                          Get.to(() =>
                                                                              const SendInvoiceIapScreen(
                                                                                page: 'Print',
                                                                              ));
                                                                        }
                                                                      }
                                                                    } else {
                                                                      showSnackBar(
                                                                        title:
                                                                            'Client',
                                                                        message:
                                                                            'No Template Found',
                                                                        bgColor:
                                                                            AppColors.red,
                                                                      );
                                                                    }
                                                                  },
                                                                  child: Assets
                                                                      .icons
                                                                      .icPrinterGray
                                                                      .svg(
                                                                          height:
                                                                              18,
                                                                          width:
                                                                              18)
                                                                      .paddingAll(
                                                                          7)),
                                                              Gap(5.h),
                                                              InkWell(
                                                                  onTap: () {
                                                                    if (templateUrl
                                                                        .isNotEmpty) {
                                                                      if (appController
                                                                          .isUserGuest) {
                                                                        showGuestAlertDailoge();
                                                                      } else if (StorageService
                                                                              .getWithoutIAPUsingFeatureCount() <
                                                                          appController
                                                                              .withoutIAPUsingFeatureCount) {
                                                                        FileStoreLocalStorageUtils
                                                                            .openDownloadedFile(
                                                                          context,
                                                                          templateUrl,
                                                                          pl,
                                                                        );
                                                                        appController
                                                                            .updateUserWithoutUsingIAPFeatureCount();
                                                                      } else if (isFree) {
                                                                        FileStoreLocalStorageUtils
                                                                            .openDownloadedFile(
                                                                          context,
                                                                          templateUrl,
                                                                          pl,
                                                                        );
                                                                      } else {
                                                                        if (subActive ??
                                                                            false) {
                                                                          FileStoreLocalStorageUtils
                                                                              .openDownloadedFile(
                                                                            context,
                                                                            templateUrl,
                                                                            pl,
                                                                          );
                                                                        } else {
                                                                          Get.to(() =>
                                                                              const SendInvoiceIapScreen(
                                                                                page: 'Preview',
                                                                              ));
                                                                        }
                                                                      }
                                                                    } else {
                                                                      showSnackBar(
                                                                        title:
                                                                            'Client',
                                                                        message:
                                                                            'No Template Found',
                                                                        bgColor:
                                                                            AppColors.red,
                                                                      );
                                                                    }
                                                                  },
                                                                  child: Assets
                                                                      .icons
                                                                      .icPreviewGray
                                                                      .svg(
                                                                          height:
                                                                              18,
                                                                          width:
                                                                              18)
                                                                      .paddingAll(
                                                                          7)),
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  } else {
                                    return Center(
                                      child: SizedBox(
                                        height: 200.h,
                                        child: Lottie.asset(
                                            'assets/animation/No_Data_Found.zip',
                                            fit: BoxFit.cover),
                                      ),
                                    );
                                  }
                                }),
                              ),
                            ],
                          ),

                          /// ########## TRANSACTION TAB VIEW ##########

                          Column(
                            children: [
                              Container(
                                height: 75.h,
                                width: Get.width,
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.tileBoxShadow,
                                      spreadRadius: 0,
                                      blurRadius: 2,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: GetBuilder<ClientPageController>(
                                    builder: (ctrl) {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    itemCount: ctrl.overViewTypes.length,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      String title = ctrl.overViewTypes[index];
                                      return Padding(
                                        padding: EdgeInsets.all(7.sp),
                                        child: GestureDetector(
                                          onTap: () {
                                            ctrl.onTypeChanged(index);
                                          },
                                          child: Container(
                                            height: 30.h,
                                            width: 125.w,
                                            decoration: BoxDecoration(
                                              color: ctrl.selectedType == index
                                                  ? AppColors()
                                                      .dynamicThemeColor
                                                  : AppColors.webBg,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            child: Center(
                                              child: Text(
                                                title,
                                                style: TextStyles.medium(
                                                  15.sp,
                                                  fontColor:
                                                      ctrl.selectedType == index
                                                          ? AppColors.white
                                                          : AppColors
                                                              .blueShade2nd,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }),
                              ),
                              Gap(15.h),
                              Expanded(
                                child: GetBuilder<ClientPageController>(
                                    builder: (ctrl) {
                                  return ctrl.selectedType == 0
                                      ? (ctrl.clientDetail?.data?.invoices
                                                  ?.isNotEmpty ??
                                              false)
                                          ? ListView.separated(
                                              shrinkWrap: true,
                                              itemCount: ctrl.clientDetail?.data
                                                      ?.invoices?.length ??
                                                  0,
                                              separatorBuilder:
                                                  (BuildContext context,
                                                          int index) =>
                                                      Gap(14.h),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 10.w),
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int index) {
                                                Invoice data = ctrl
                                                        .clientDetail
                                                        ?.data
                                                        ?.invoices?[index] ??
                                                    Invoice();
                                                String templateUrl = ctrl
                                                        .clientDetail
                                                        ?.data
                                                        ?.invoices?[index]
                                                        .templateUrl ??
                                                    '';
                                                return Obx(() {
                                                  return GestureDetector(
                                                    child: Container(
                                                      width: Get.width,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: AppColors
                                                                  .tileBoxShadow,
                                                              spreadRadius: 0,
                                                              blurRadius: 0,
                                                              offset:
                                                                  Offset(0, 3)),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          InkWell(
                                                            onTap: () {
                                                              // Navigator.push(
                                                              //   context,
                                                              //   MaterialPageRoute(
                                                              //     builder: (context) =>
                                                              //         CommonPreviewUpdateDeleteView(
                                                              //           pageType: 'Invoice',
                                                              //           issuedate:
                                                              //           invoiceData.issueDate ??
                                                              //               DateTime.now(),
                                                              //           dueDate: invoiceData.dueDate ??
                                                              //               DateTime.now(),
                                                              //           typeNumber:
                                                              //           invoiceData.invoiceNumber ??
                                                              //               '',
                                                              //           status:
                                                              //           invoiceData.invoiceStatus ??
                                                              //               '',
                                                              //           clientName:
                                                              //           invoiceData.client?.name ??
                                                              //               '',
                                                              //           totalAmount: invoiceData.total
                                                              //               ?.toString() ??
                                                              //               '',
                                                              //           typesData: invoiceData,
                                                              //         ),
                                                              //   ),
                                                              // );
                                                            },
                                                            onLongPress: () {
                                                              // Get.bottomSheet(
                                                              //   ActionSheet(
                                                              //     type: type,
                                                              //     id: invoiceData.id ?? '',
                                                              //     status:
                                                              //     invoiceData.invoiceStatus ?? '',
                                                              //     data: invoiceData,
                                                              //     invoiceData: invoiceData,
                                                              //   ),
                                                              //   isScrollControlled: true,
                                                              // );
                                                            },
                                                            child: Padding(
                                                              padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          16,
                                                                      vertical:
                                                                          8) +
                                                                  const EdgeInsets
                                                                      .only(
                                                                      top: 8),
                                                              child: Column(
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                            ctrl.clientDetail?.data?.client?.name ??
                                                                                '',
                                                                            style: TextStyles
                                                                                .semiBold(
                                                                              16.sp,
                                                                            ),
                                                                            maxLines:
                                                                                2,
                                                                            overflow:
                                                                                TextOverflow.ellipsis),
                                                                      ),
                                                                      Gap(10.w),
                                                                      Expanded(
                                                                        child:
                                                                            Align(
                                                                          alignment:
                                                                              Alignment.centerRight,
                                                                          child: Text(
                                                                              '${appController.currencySymbolOnly}${moneyFormatter(data.total ?? 0)}',
                                                                              // '${appController.currencySymbolOnly}${data.total ?? 0}',
                                                                              style: TextStyles.semiBold(16.sp, fontColor: AppColors().dynamicThemeColor),
                                                                              maxLines: 2,
                                                                              overflow: TextOverflow.ellipsis),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Gap(3),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          data.invoiceNumber ??
                                                                              '',
                                                                          maxLines:
                                                                              1,
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
                                                                          style:
                                                                              TextStyles.medium(
                                                                            16.sp,
                                                                            fontColor:
                                                                                AppColors.grey929da9,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Gap(5.sp),
                                                                      Text(
                                                                        "Due Date: ${DateFormat('d MMM y').format(data.dueDate ?? DateTime.now())}",
                                                                        style: TextStyles
                                                                            .medium(
                                                                          16.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Gap(5),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          const Separator(
                                                            color: AppColors
                                                                .d9d9d9,
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        5),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                (data.invoiceStatus ==
                                                                        'Paid')
                                                                    ? greenLabel(
                                                                        label:
                                                                            'Paid')
                                                                    : (data.invoiceStatus ==
                                                                            'Unpaid')
                                                                        ? yellowLabel(
                                                                            label:
                                                                                'Unpaid')
                                                                        : (data.invoiceStatus ==
                                                                                'OverDue')
                                                                            ? redLabel(label: 'OverDue')
                                                                            : draftLabel(),
                                                                Gap(10.h),
                                                                Expanded(
                                                                  child: Text(
                                                                    DateFormat(
                                                                            'd MMM y')
                                                                        .format(
                                                                      data.issueDate ??
                                                                          DateTime
                                                                              .now(),
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    style: TextStyles
                                                                        .medium(
                                                                      14.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .c545454,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareByWhatsapp(context, templateUrl, pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icWhatsappGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareReport(context, templateUrl, pl, 'Share');
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icShareGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.printPdf(context: context, reportURL: templateUrl, btnType: 'Share', pl: pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Print',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPrinterGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.openDownloadedFile(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Preview',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPreviewGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                });
                                              },
                                            )
                                          : Center(
                                              heightFactor: 2.5.sp,
                                              child: Padding(
                                                padding:
                                                    EdgeInsets.only(right: 5.w),
                                                child: SizedBox(
                                                  height: 200.h,
                                                  child: Lottie.asset(
                                                      'assets/animation/No_Data_Found.zip',
                                                      fit: BoxFit.cover),
                                                ),
                                              ),
                                            )
                                      : ctrl.selectedType == 1
                                          ? (ctrl.clientDetail?.data?.estimates
                                                      ?.isNotEmpty ??
                                                  false)
                                              ? ListView.separated(
                                                  shrinkWrap: true,
                                                  itemCount: (ctrl
                                                          .clientDetail
                                                          ?.data
                                                          ?.estimates
                                                          ?.length ??
                                                      0),
                                                  separatorBuilder:
                                                      (BuildContext context,
                                                              int index) =>
                                                          Gap(14.h),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10.w),
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    Estimate data = ctrl
                                                                .clientDetail
                                                                ?.data
                                                                ?.estimates?[
                                                            index] ??
                                                        Estimate();
                                                    String templateUrl =
                                                        data.templateUrl ?? '';
                                                    return Container(
                                                      width: Get.width,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: AppColors
                                                                  .tileBoxShadow,
                                                              spreadRadius: 0,
                                                              blurRadius: 0,
                                                              offset:
                                                                  Offset(0, 3)),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          InkWell(
                                                            onTap: () {},
                                                            onLongPress: () {},
                                                            child: Padding(
                                                              padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          16,
                                                                      vertical:
                                                                          8) +
                                                                  const EdgeInsets
                                                                      .only(
                                                                      top: 8),
                                                              child: Column(
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                            ctrl.clientDetail?.data?.client?.name ??
                                                                                '',
                                                                            style: TextStyles
                                                                                .semiBold(
                                                                              16.sp,
                                                                            ),
                                                                            maxLines:
                                                                                2,
                                                                            overflow:
                                                                                TextOverflow.ellipsis),
                                                                      ),
                                                                      Gap(10.w),
                                                                      Expanded(
                                                                        child:
                                                                            Align(
                                                                          alignment:
                                                                              Alignment.centerRight,
                                                                          child: Text(
                                                                              '${appController.currencySymbolOnly}${moneyFormatter(data.total ?? 0)}',
                                                                              // '${appController.currencySymbolOnly}${data.total ?? 0}',
                                                                              style: TextStyles.semiBold(16.sp, fontColor: AppColors().dynamicThemeColor),
                                                                              maxLines: 2,
                                                                              overflow: TextOverflow.ellipsis),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Gap(3),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            Text(
                                                                          data.estimateNumber ??
                                                                              '',
                                                                          maxLines:
                                                                              1,
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
                                                                          style:
                                                                              TextStyles.medium(
                                                                            16.sp,
                                                                            fontColor:
                                                                                AppColors.grey929da9,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Gap(5.sp),
                                                                      Text(
                                                                        "Due Date: ${DateFormat('d MMM y').format(data.dueDate ?? DateTime.now())}",
                                                                        style: TextStyles
                                                                            .medium(
                                                                          16.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const Gap(5),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          const Separator(
                                                            color: AppColors
                                                                .d9d9d9,
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        5),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Container(
                                                                  height: 25.h,
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              10.w),
                                                                  decoration: BoxDecoration(
                                                                      color: data.estimateStatus ==
                                                                              'Checked'
                                                                          ? AppColors().dynamicThemeColor.withOpacity(
                                                                              .15)
                                                                          : AppColors.orange.withOpacity(
                                                                              .15),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5.r)),
                                                                  child: Center(
                                                                    child: Text(
                                                                      data.estimateStatus ==
                                                                              'Checked'
                                                                          ? 'Checked'
                                                                          : 'Unchecked',
                                                                      style: TextStyles
                                                                          .semiBold(
                                                                        14.sp,
                                                                        fontColor: data.estimateStatus ==
                                                                                'Checked'
                                                                            ? AppColors().dynamicThemeColor
                                                                            : AppColors.orange,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Gap(10.h),
                                                                Expanded(
                                                                  child: Text(
                                                                    DateFormat(
                                                                            'd MMM y')
                                                                        .format(
                                                                      data.issueDate ??
                                                                          DateTime
                                                                              .now(),
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    style: TextStyles
                                                                        .medium(
                                                                      14.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .c545454,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareByWhatsapp(context, templateUrl, pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icWhatsappGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareReport(context, templateUrl, pl, 'Share');
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icShareGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.printPdf(context: context, reportURL: templateUrl, btnType: 'Share', pl: pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Print',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPrinterGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.openDownloadedFile(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Preview',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPreviewGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );

                                                    /// ========== OLD DESIGN ========== ///
                                                    /* return Container(
                                                      width: Get.width,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.sp),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: AppColors
                                                                  .tileBoxShadow,
                                                              spreadRadius: 0,
                                                              blurRadius: 0,
                                                              offset:
                                                                  Offset(0, 3)),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 18.sp,
                                                              top: 16.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                      ctrl.clientDetail?.data?.client?.name ??
                                                                          '',
                                                                      style: TextStyles
                                                                          .semiBold(
                                                                        16.sp,
                                                                        fontColor:
                                                                            AppColors.blueShade2nd,
                                                                      ),
                                                                      maxLines:
                                                                          2,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis),
                                                                ),
                                                                Gap(10.w),
                                                                Expanded(
                                                                  child: Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .centerRight,
                                                                    child: Text(
                                                                        '${appController.currencySymbolOnly}${data.total}',
                                                                        style: TextStyles
                                                                            .semiBold(
                                                                          16.sp,
                                                                          fontColor:
                                                                              AppColors().dynamicThemeColor,
                                                                        ),
                                                                        maxLines:
                                                                            2,
                                                                        overflow:
                                                                            TextOverflow.ellipsis),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(3.h),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 18.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    'Estimate Number : ${data.estimateNumber}',
                                                                    style: TextStyles
                                                                        .medium(
                                                                      13.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .c666666,
                                                                    ),
                                                                    maxLines: 1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ),
                                                                Text.rich(
                                                                  TextSpan(
                                                                    text:
                                                                        'Due Date: ',
                                                                    style: TextStyles.semiBold(
                                                                        13.sp,
                                                                        fontColor:
                                                                            AppColors().dynamicThemeColor),
                                                                    children: [
                                                                      TextSpan(
                                                                        text: DateFormat('d MMMM y').format(data.dueDate ??
                                                                            DateTime.now()),
                                                                        style: TextStyles
                                                                            .semiBold(
                                                                          13.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9,
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(15.h),
                                                          const DottedLine(
                                                            dashColor: AppColors
                                                                .d9d9d9,
                                                          ),
                                                          Gap(17.h),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 14.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  DateFormat(
                                                                          'd MMMM y')
                                                                      .format(data
                                                                              .issueDate ??
                                                                          DateTime
                                                                              .now()),
                                                                  style:
                                                                      TextStyles
                                                                          .medium(
                                                                    13.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .c666666,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  height: 25.h,
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              10.w),
                                                                  decoration: BoxDecoration(
                                                                      color: data.estimateStatus ==
                                                                              'Checked'
                                                                          ? AppColors().dynamicThemeColor.withOpacity(
                                                                              .15)
                                                                          : AppColors.orange.withOpacity(
                                                                              .15),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5.r)),
                                                                  child: Center(
                                                                    child: Text(
                                                                      data.estimateStatus ==
                                                                              'Checked'
                                                                          ? 'Checked'
                                                                          : 'Unchecked',
                                                                      style: TextStyles
                                                                          .semiBold(
                                                                        14.sp,
                                                                        fontColor: data.estimateStatus ==
                                                                                'Checked'
                                                                            ? AppColors().dynamicThemeColor
                                                                            : AppColors.orange,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                              context,
                                                                              data.templateUrl ?? '',
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icWhatsappGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareReport(context, data.templateUrl ?? '', pl, 'Share');
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icShareGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: data.templateUrl ?? '',
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.printPdf(context: context, reportURL: data.templateUrl ?? '', btnType: 'Share', pl: pl);
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPrinterGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              data.templateUrl ?? '',
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.openDownloadedFile(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPreviewGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(5.h),
                                                        ],
                                                      ),
                                                    );*/
                                                  },
                                                )
                                              : Center(
                                                  heightFactor: 2.5.sp,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 5.w),
                                                    child: SizedBox(
                                                      height: 200.h,
                                                      child: Lottie.asset(
                                                          'assets/animation/No_Data_Found.zip',
                                                          fit: BoxFit.cover),
                                                    ),
                                                  ),
                                                )
                                          : (ctrl
                                                      .clientDetail
                                                      ?.data
                                                      ?.deliveryNotes
                                                      ?.isNotEmpty ??
                                                  false)
                                              ? ListView.separated(
                                                  shrinkWrap: true,
                                                  separatorBuilder:
                                                      (BuildContext context,
                                                              int index) =>
                                                          Gap(14.h),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10.w),
                                                  itemCount: ctrl
                                                          .clientDetail
                                                          ?.data
                                                          ?.deliveryNotes
                                                          ?.length ??
                                                      0,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    DeliveryNote data = ctrl
                                                                .clientDetail
                                                                ?.data
                                                                ?.deliveryNotes?[
                                                            index] ??
                                                        DeliveryNote();
                                                    String templateUrl =
                                                        data.templateUrl ?? '';
                                                    return Container(
                                                      width: Get.width,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5.r),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: AppColors
                                                                  .tileBoxShadow,
                                                              spreadRadius: 0,
                                                              blurRadius: 0,
                                                              offset:
                                                                  Offset(0, 3)),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        8) +
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 8),
                                                            child: Column(
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child: Text(
                                                                          ctrl.clientDetail?.data?.client?.name ??
                                                                              '',
                                                                          style: TextStyles
                                                                              .semiBold(
                                                                            16.sp,
                                                                          ),
                                                                          maxLines:
                                                                              2,
                                                                          overflow:
                                                                              TextOverflow.ellipsis),
                                                                    ),
                                                                    Gap(10.w),
                                                                    Expanded(
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.centerRight,
                                                                        child:
                                                                            Text(
                                                                          '${appController.currencySymbolOnly}${double.parse(data.total?.toString() ?? '0').toStringAsFixed(2)}',
                                                                          // '${appController.currencySymbolOnly}${data.total ?? 0}',
                                                                          style: TextStyles.semiBold(
                                                                              16.sp,
                                                                              fontColor: AppColors().dynamicThemeColor),
                                                                          maxLines:
                                                                              2,
                                                                          overflow:
                                                                              TextOverflow.ellipsis,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Gap(3),
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        data.deliveryNumber ??
                                                                            '',
                                                                        maxLines:
                                                                            1,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        style: TextStyles
                                                                            .medium(
                                                                          16.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Gap(5.sp),
                                                                    Text(
                                                                      "Due Date: ${DateFormat('d MMM y').format(data.deliveryDate ?? DateTime.now())}",
                                                                      style: TextStyles
                                                                          .medium(
                                                                        16.sp,
                                                                        fontColor:
                                                                            AppColors.grey929da9,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const Gap(5),
                                                              ],
                                                            ),
                                                          ),
                                                          const Separator(
                                                            color: AppColors
                                                                .d9d9d9,
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        16,
                                                                    vertical:
                                                                        5),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                (data.delieveryStatus ==
                                                                        'Delivered')
                                                                    ? Container(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        padding:
                                                                            EdgeInsets.symmetric(horizontal: 10.w),
                                                                        height:
                                                                            25.h,
                                                                        decoration: BoxDecoration(
                                                                            color:
                                                                                AppColors.green.withOpacity(.15),
                                                                            borderRadius: BorderRadius.circular(5.r)),
                                                                        child:
                                                                            Text(
                                                                          'Delivered',
                                                                          style: TextStyles.semiBold(
                                                                              14.sp,
                                                                              fontColor: AppColors().dynamicThemeColor),
                                                                        ),
                                                                      )
                                                                    : const SizedBox
                                                                        .shrink(),
                                                                Row(
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                templateUrl,
                                                                                pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareByWhatsapp(context, templateUrl, pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icWhatsappGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareReport(context, templateUrl, pl, 'Share');
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Send',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icShareGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: templateUrl,
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.printPdf(context: context, reportURL: templateUrl, btnType: 'Share', pl: pl);
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Print',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPrinterGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (appController
                                                                              .isUserGuest) {
                                                                            showGuestAlertDailoge();
                                                                          } else if (StorageService.getWithoutIAPUsingFeatureCount() <
                                                                              appController.withoutIAPUsingFeatureCount) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                            appController.updateUserWithoutUsingIAPFeatureCount();
                                                                          } else if (isFree) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              templateUrl,
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.openDownloadedFile(
                                                                                context,
                                                                                templateUrl,
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              Get.to(() => const SendInvoiceIapScreen(
                                                                                    page: 'Preview',
                                                                                  ));
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPreviewGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );

                                                    /// ========== OLD DESIGN ========== ///
                                                    /*return Container(
                                                      width: Get.width,
                                                      decoration: BoxDecoration(
                                                        color: AppColors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8.sp),
                                                        boxShadow: const [
                                                          BoxShadow(
                                                              color: AppColors
                                                                  .tileBoxShadow,
                                                              spreadRadius: 0,
                                                              blurRadius: 0,
                                                              offset:
                                                                  Offset(0, 3)),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 18.sp,
                                                              top: 16.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                      ctrl.clientDetail?.data?.client?.name ??
                                                                          '',
                                                                      style: TextStyles
                                                                          .semiBold(
                                                                        16.sp,
                                                                        fontColor:
                                                                            AppColors.blueShade2nd,
                                                                      ),
                                                                      maxLines:
                                                                          2,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis),
                                                                ),
                                                                Gap(10.w),
                                                                Expanded(
                                                                  child: Align(
                                                                    alignment:
                                                                        Alignment
                                                                            .centerRight,
                                                                    child: Text(
                                                                        '${appController.currencySymbolOnly}${data.total}',
                                                                        style: TextStyles
                                                                            .semiBold(
                                                                          16.sp,
                                                                          fontColor:
                                                                              AppColors().dynamicThemeColor,
                                                                        ),
                                                                        maxLines:
                                                                            2,
                                                                        overflow:
                                                                            TextOverflow.ellipsis),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(3.h),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 18.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    'Delivery Number : ${data.deliveryNumber}',
                                                                    style: TextStyles
                                                                        .medium(
                                                                      13.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .c666666,
                                                                    ),
                                                                    maxLines: 2,
                                                                  ),
                                                                ),
                                                                Text.rich(
                                                                  TextSpan(
                                                                    text:
                                                                        'Due Date: ',
                                                                    style: TextStyles.semiBold(
                                                                        13.sp,
                                                                        fontColor:
                                                                            AppColors().dynamicThemeColor),
                                                                    children: [
                                                                      TextSpan(
                                                                        text: DateFormat('d MMMM y').format(data.deliveryDate ??
                                                                            DateTime.now()),
                                                                        style: TextStyles
                                                                            .semiBold(
                                                                          13.sp,
                                                                          fontColor:
                                                                              AppColors.grey929da9,
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(15.h),
                                                          const DottedLine(
                                                            dashColor: AppColors
                                                                .d9d9d9,
                                                          ),
                                                          Gap(17.h),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                              left: 14.sp,
                                                              right: 12.sp,
                                                            ),
                                                            child: Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  DateFormat(
                                                                          'd MMMM y')
                                                                      .format(data
                                                                              .issueDate ??
                                                                          DateTime
                                                                              .now()),
                                                                  style:
                                                                      TextStyles
                                                                          .medium(
                                                                    13.sp,
                                                                    fontColor:
                                                                        AppColors
                                                                            .c666666,
                                                                  ),
                                                                ),
                                                                if (data.delieveryStatus ==
                                                                    'Delivered')
                                                                  Container(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            10.w),
                                                                    height:
                                                                        25.h,
                                                                    decoration: BoxDecoration(
                                                                        color: AppColors
                                                                            .green
                                                                            .withOpacity(
                                                                                .15),
                                                                        borderRadius:
                                                                            BorderRadius.circular(5.r)),
                                                                    child: Text(
                                                                      'Delivered',
                                                                      style: TextStyles.semiBold(
                                                                          14.sp,
                                                                          fontColor:
                                                                              AppColors().dynamicThemeColor),
                                                                    ),
                                                                  ),
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                              context,
                                                                              data.templateUrl ?? '',
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icWhatsappGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.shareReport(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                                'Share');
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.shareReport(context, data.templateUrl ?? '', pl, 'Share');
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icShareGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.printPdf(
                                                                                context: context,
                                                                                reportURL: data.templateUrl ?? '',
                                                                                btnType: 'Share',
                                                                                pl: pl);
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.printPdf(context: context, reportURL: data.templateUrl ?? '', btnType: 'Share', pl: pl);
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPrinterGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                    Gap(5.h),
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          if (isFree) {
                                                                            FileStoreLocalStorageUtils.openDownloadedFile(
                                                                              context,
                                                                              data.templateUrl ?? '',
                                                                              pl,
                                                                            );
                                                                          } else {
                                                                            if (subActive ??
                                                                                false) {
                                                                              FileStoreLocalStorageUtils.openDownloadedFile(
                                                                                context,
                                                                                data.templateUrl ?? '',
                                                                                pl,
                                                                              );
                                                                            } else {
                                                                              
          if (appController.isShowNewIAP == true) {
            Get.toNamed(Routes.NEW_IAP_SCREEN);
          } else {
            Get.toNamed(
              Routes.SUBSCRIPTION_PAGE,
            );
          }
                                                                            }
                                                                          }
                                                                        },
                                                                        child: Assets
                                                                            .icons
                                                                            .icPreviewGray
                                                                            .svg(
                                                                                height: 18,
                                                                                width: 18)
                                                                            .paddingAll(7)),
                                                                  ],
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(5.h),
                                                        ],
                                                      ),
                                                    );*/
                                                  },
                                                )
                                              : Center(
                                                  heightFactor: 2.5.sp,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 5.w),
                                                    child: SizedBox(
                                                      height: 200.h,
                                                      child: Lottie.asset(
                                                          'assets/animation/No_Data_Found.zip',
                                                          fit: BoxFit.cover),
                                                    ),
                                                  ),
                                                );
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            : const Center(
                child: SizedBox(
                    height: 40, width: 40, child: CircularProgressIndicator())),
      );
    });
  }
}
