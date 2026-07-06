part of 'home_page_view.dart';

class AllTypesInvoiceData extends StatefulWidget {
  DashboardFilter type;
  String? date;
  String? startDate;
  String? endDate;
  String? invType;
  bool? isFromDashBoard;

  AllTypesInvoiceData({
    super.key,
    required this.type,
    this.date,
    this.invType,
    this.startDate,
    this.endDate,
    this.isFromDashBoard = false,
  });

  @override
  State<AllTypesInvoiceData> createState() => _AllTypesInvoiceDataState();
}

class _AllTypesInvoiceDataState extends State<AllTypesInvoiceData> {
  FocusNode searchFocusNode = FocusNode();
  ScrollController scrollController = ScrollController();
  TextEditingController searchController = TextEditingController();
  GetSingleInvoiceModel? getSingleInvoiceModel;
  GetSinglePurchaseModel? getSinglePurchaseModel;
  GetSingleEstimateModel? getSingleEstimateModel;
  GetSingleDeliveryNoteModel? getSingleDeliveryNoteModel;
  GetSingleExpenssModel? getSingleExpenssModel;
  StreamController<TypeWiseDataModel> streamController =
      StreamController<TypeWiseDataModel>();

  Stream<TypeWiseDataModel> get allTypesDataStream => streamController.stream;
  int page = 1;
  bool isLoading = false;
  bool isSearchEnable = false;
  List<TypeWiseData> allData = [];

  Future<void> getAllTypeWiseData(
      String type, String search, String invType) async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await DashboardRepository.getTypeWiseInvoiceData(
        id: StorageService.getBusinessId(),
        type: type,
        date: widget.date ?? '',
        page: '$page',
        searchVal: search,
        invType: invType,
        startDate: widget.startDate ?? '',
        endDate: widget.endDate ?? '',
      );
      allData.clear(); // Clear existing data
      allData.addAll(res?.data ?? {}); // Add new fetched data
      streamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  void paginationData(String type) async {
    setState(() {
      isLoading = true;
      page++;
    });
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await DashboardRepository.getTypeWiseInvoiceData(
        id: StorageService.getBusinessId(),
        type: type,
        date: widget.date ?? '',
        page: '$page',
        searchVal: searchController.text,
        invType: widget.invType ?? '',
        startDate: widget.startDate ?? '',
        endDate: widget.endDate ?? '',
      );
      allData.addAll(res?.data ?? {}); // Append new data to existing list
      streamController.sink.add(res!);
      isLoading = false;
      setState(() {});
    } catch (e) {
      isLoading = false;
      setState(() {});
      log(e.toString());
    }
  }

  paginationFunc() {
    if (scrollController.position.atEdge) {
      paginationData((widget.type.name == 'Invoice')
          ? 'invoices'
          : (widget.type.name == 'Delivery Note')
              ? 'delivery-notes'
              : (widget.type.name == 'Expense')
                  ? 'expences'
                  : (widget.type.name == 'Purchase')
                      ? 'purchases'
                      : (widget.type.name == 'Estimate')
                          ? 'estimates'
                          : 'invoices');
    }
  }

  @override
  void dispose() {
    streamController.close();
    scrollController.dispose();
    scrollController.removeListener(paginationFunc);
    super.dispose();
  }

  @override
  void initState() {
    scrollController.addListener(paginationFunc);
    super.initState();
  }

  onTapSingleInvoice(ProgressLoader pl, String id) async {
    await pl.show();
    try {
      if (widget.type.name == 'Invoice') {
        getSingleInvoiceModel =
            await InvoiceRepository.getInvoicesById(invoiceId: id);
        await pl.hide();
        DateTime issueDate =
            getSingleInvoiceModel?.data?.issueDate ?? DateTime.now();
        DateTime dueDate =
            getSingleInvoiceModel?.data?.dueDate ?? DateTime.now();
        if (widget.isFromDashBoard == true) {
          Get.back();
        }

        await Get.to(() => CommonPreviewUpdateDeleteView(
              templateUrl: getSingleInvoiceModel?.data?.templateUrl ?? '',
              pageType: widget.type.name,
              issuedate: issueDate,
              dueDate: dueDate,
              typeNumber: getSingleInvoiceModel?.data?.invoiceNumber ?? '',
              status: getSingleInvoiceModel?.data?.invoiceStatus ?? '',
              clientName: getSingleInvoiceModel?.data?.client?.name ?? '',
              totalAmount: getSingleInvoiceModel?.data?.total?.toString() ?? '',
              typesData: getSingleInvoiceModel!.data,
              fromCreate: false,
            ));
      } else if (widget.type.name == 'Estimate') {
        getSingleEstimateModel =
            await EstimateRepository.getEstimateById(estimateId: id);
        await pl.hide();
        DateTime issueDate =
            getSingleEstimateModel?.data?.issueDate ?? DateTime.now();
        DateTime dueDate =
            getSingleEstimateModel?.data?.dueDate ?? DateTime.now();

        if (widget.isFromDashBoard == true) {
          Get.back();
        }
        await Get.to(() => CommonPreviewUpdateDeleteView(
              templateUrl: getSingleEstimateModel?.data?.templateUrl ?? '',
              pageType: widget.type.name,
              issuedate: issueDate,
              dueDate: dueDate,
              typeNumber: getSingleEstimateModel?.data?.estimateNumber ?? '',
              status: getSingleEstimateModel?.data?.estimateStatus ?? '',
              clientName: getSingleEstimateModel?.data?.client?.name ?? '',
              totalAmount:
                  getSingleEstimateModel?.data?.total?.toString() ?? '',
              typesData: getSingleEstimateModel?.data,
              fromCreate: false,
            ));
      } else if (widget.type.name == 'Delivery Note') {
        getSingleDeliveryNoteModel =
            await DeliveryNoteRepository.getDeliveryNoteById(deliveId: id);
        await pl.hide();
        DateTime issueDate =
            getSingleDeliveryNoteModel?.data?.issueDate ?? DateTime.now();
        DateTime dueDate =
            getSingleDeliveryNoteModel?.data?.deliveryDate ?? DateTime.now();
        if (widget.isFromDashBoard == true) {
          Get.back();
        }

        await Get.to(() => CommonPreviewUpdateDeleteView(
              templateUrl: getSingleDeliveryNoteModel?.data?.templateUrl ?? '',
              pageType: 'Delivery',
              issuedate: issueDate,
              dueDate: dueDate,
              typeNumber:
                  getSingleDeliveryNoteModel?.data?.deliveryNumber ?? '',
              status: getSingleDeliveryNoteModel?.data?.deliveryStatus ?? '',
              clientName: getSingleDeliveryNoteModel?.data?.client?.name ?? '',
              totalAmount:
                  getSingleDeliveryNoteModel?.data?.total?.toString() ?? '',
              typesData: getSingleDeliveryNoteModel?.data,
              fromCreate: false,
            ));
      } else if (widget.type.name == 'Purchase') {
        getSinglePurchaseModel =
            await PurchaseRecordRepository.getPurchaseById(purchaseId: id);
        await pl.hide();
        DateTime issueDate =
            getSinglePurchaseModel?.data?.purchaseDate ?? DateTime.now();
        DateTime dueDate =
            getSinglePurchaseModel?.data?.dueDate ?? DateTime.now();

        if (widget.isFromDashBoard == true) {
          Get.back();
        }

        await Get.to(() => CommonPreviewUpdateDeleteView(
              templateUrl: getSinglePurchaseModel?.data?.templateUrl ?? '',
              pageType: 'Purchase',
              issuedate: issueDate,
              dueDate: dueDate,
              typeNumber: getSinglePurchaseModel?.data?.purchaseName ?? '',
              status: getSinglePurchaseModel?.data?.status ?? '',
              clientName: getSinglePurchaseModel?.data?.supplier?.name ?? '',
              totalAmount:
                  getSinglePurchaseModel?.data?.total?.toString() ?? '',
              typesData: getSinglePurchaseModel?.data,
              fromCreate: false,
            ));
      } else if (widget.type.name == 'Expense') {
        ExpensePageController expenssController =
            Get.put(ExpensePageController());
        getSingleExpenssModel =
            await ExpenseRepository.getEspanssById(expenssId: id);
        await pl.hide();
        await Get.to(() => CreateExpensePage(
              expense: getSingleExpenssModel?.data,
            ));
      }
      await getAllTypeWiseData(
          (widget.type.name == 'Invoice')
              ? 'invoices'
              : (widget.type.name == 'Delivery Note')
                  ? 'delivery-notes'
                  : (widget.type.name == 'Expense')
                      ? 'expences'
                      : (widget.type.name == 'Purchase')
                          ? 'purchases'
                          : (widget.type.name == 'Estimate')
                              ? 'estimates'
                              : 'invoices',
          '',
          widget.invType ?? '');
      await pl.hide();
      setState(() {});
    } on DioException catch (e) {
      await pl.hide();
      log(e.toString());
    } catch (e) {
      await pl.hide();
      log(e.toString());
    }
    await pl.hide();
  }

  onLongPressed(ProgressLoader pl, {String? id, String? status}) async {
    await pl.show();
    try {
      if (widget.type.name.toLowerCase() == 'invoice') {
        getSingleInvoiceModel =
            await InvoiceRepository.getInvoicesById(invoiceId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.invoice,
            id: id ?? '',
            status: status ?? '',
            invoiceData: getSingleInvoiceModel?.data ?? InvoiceData(),
            data: getSingleInvoiceModel?.data ?? InvoiceData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (widget.type.name.toLowerCase() == 'estimate') {
        getSingleEstimateModel =
            await EstimateRepository.getEstimateById(estimateId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.estimate,
            id: id ?? '',
            status: getSingleEstimateModel?.data?.estimateStatus ?? '',
            estimateData: getSingleEstimateModel?.data ?? EstimateData(),
            data: getSingleEstimateModel?.data ?? EstimateData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (widget.type.name.toLowerCase() == 'delivery note') {
        getSingleDeliveryNoteModel =
            await DeliveryNoteRepository.getDeliveryNoteById(
                deliveId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          ActionSheet(
            type: Types.deliveryNote,
            id: id ?? '',
            status: getSingleDeliveryNoteModel?.data?.deliveryStatus ?? '',
            deliveryNoteData:
                getSingleDeliveryNoteModel?.data ?? DeliveryNoteData(),
            data: getSingleDeliveryNoteModel?.data ?? DeliveryNoteData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (widget.type.name.toLowerCase() == 'purchase') {
        getSinglePurchaseModel = await PurchaseRecordRepository.getPurchaseById(
            purchaseId: id ?? '');
        await pl.hide();
        Get.bottomSheet(
          PurchaseRecordActionSheet(
            data: getSinglePurchaseModel?.data ?? PurchaseData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      if (widget.type.name.toLowerCase() == 'expense') {
        getSingleExpenssModel =
            await ExpenseRepository.getEspanssById(expenssId: id ?? '');
        await pl.hide();
        if (ExpensePageController().initialized == false) {
          Get.put(ExpensePageController());
        }
        Get.bottomSheet(
          ExpenseActionSheet(
            expenseData: getSingleExpenssModel?.data ?? ExpenseData(),
            isAllData: true,
          ),
          isScrollControlled: true,
        );
      }
      setState(() {});
    } on DioException catch (e) {
      await pl.hide();
      showSnackBar(
        title: widget.type.name,
        message: e.response?.data['message'] ?? 'Something went wrong',
        bgColor: AppColors.red,
      );
    } catch (e) {
      await pl.hide();
    }
  }

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GestureDetector(
      onTap: () {
        appController.closeKeyboard();
      },
      child: Scaffold(
          backgroundColor: AppColors.webBg,
          appBar: AppBar(
            leading: InkWell(
              child: Center(child: Assets.icons.backArrow.svg()),
              onTap: () {
                Get.back();
              },
            ),
            scrolledUnderElevation: 0,
            backgroundColor: AppColors.white,
            title: InkWell(
                child: Text(widget.type.name, style: TextStyles.bold(22.sp))),
            actions: [
              if (!isSearchEnable)
                IconButton(
                  icon: Assets.icons.search.svg(),
                  onPressed: () {
                    setState(() {
                      isSearchEnable = !isSearchEnable;
                    });
                  },
                )
            ],
          ),
          body: StreamBuilder<TypeWiseDataModel?>(
            stream: allTypesDataStream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              } else if (snapshot.hasData) {
                final res = allData;
                return Stack(
                  children: [
                    NotificationListener(
                      onNotification: (notification) {
                        if (notification is ScrollEndNotification &&
                            notification.metrics.extentAfter == 0) {
                          // User has reached the end of the list
                          // Load more data or trigger pagination in flutter
                          if (snapshot.data?.pagination != null) {
                            if (snapshot.data!.pagination!.currentPage! <
                                snapshot.data!.pagination!.totalPages!) {
                              paginationFunc();
                            }
                          }
                        }
                        return false;
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: 10.h),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Visibility(
                                visible: isSearchEnable,
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 20.w) +
                                          EdgeInsets.only(bottom: 10.h),
                                  child: CommonTextField(
                                    hintText: 'Search...',
                                    fillColor: AppColors.white,
                                    controller: searchController,
                                    focusNode: searchFocusNode,
                                    prefixIcon: SizedBox(
                                      height: 18.sp,
                                      width: 18.sp,
                                      child: Center(
                                          child: Assets.icons.search.svg()),
                                    ),
                                    onChanged: (val) async {
                                      page = 1;
                                      getAllTypeWiseData(
                                          (widget.type.name == 'Invoice')
                                              ? 'invoices'
                                              : (widget.type.name ==
                                                      'Delivery Note')
                                                  ? 'delivery-notes'
                                                  : (widget.type.name ==
                                                          'Expense')
                                                      ? 'expences'
                                                      : (widget.type.name ==
                                                              'Purchase')
                                                          ? 'purchases'
                                                          : (widget.type.name ==
                                                                  'Estimate')
                                                              ? 'estimates'
                                                              : 'invoices',
                                          val,
                                          widget.invType ?? '');
                                      if (val.isEmpty) {
                                        isSearchEnable = false;
                                        setState(() {});
                                      }
                                    },
                                  ),
                                ),
                              ),
                              res.isEmpty
                                  ? Center(
                                      heightFactor: 4.5.sp,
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
                                  : ListView.builder(
                                      controller: scrollController,
                                      shrinkWrap: true,
                                      itemCount: res.length,
                                      itemBuilder: (context, i) {
                                        String type = widget.type.name;
                                        return GestureDetector(
                                          onTap: () {
                                            onTapSingleInvoice(
                                                pl, res[i].itemId ?? '');
                                          },
                                          onLongPress: () {
                                            onLongPressed(
                                              pl,
                                              id: res[i].itemId,
                                              status: res[i].status,
                                            );
                                          },
                                          child: Container(
                                            margin: EdgeInsets.symmetric(
                                                    horizontal: 20.w) +
                                                const EdgeInsets.only(
                                                    bottom: 10),
                                            // height: 140.h,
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
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16,
                                                          vertical: 8) +
                                                      const EdgeInsets.only(
                                                          top: 8),
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              (widget.type ==
                                                                      DashboardFilter
                                                                          .expenss)
                                                                  ? res[i].vendorName ??
                                                                      ''
                                                                  : res[i].client ??
                                                                      '',
                                                              maxLines: 2,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style: TextStyles
                                                                  .semiBold(
                                                                      16.sp),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              '${appController.currencySymbolOnly} ${moneyFormatter(double.parse('${res[i].total ?? 0}'))}',
                                                              // '${appController.currencySymbolOnly} ${res[i].total ?? '0'}',
                                                              maxLines: 2,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              textAlign:
                                                                  TextAlign.end,
                                                              style: TextStyles
                                                                  .semiBold(
                                                                16.sp,
                                                                fontColor:
                                                                    AppColors()
                                                                        .dynamicThemeColor,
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
                                                            child: Text(
                                                              res[i].itemName ??
                                                                  '',
                                                              style: TextStyles.medium(
                                                                  14.sp,
                                                                  fontColor:
                                                                      AppColors
                                                                          .grey929da9),
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                          Row(
                                                            children: [
                                                              (res[i].dueDate !=
                                                                      null)
                                                                  ? Text(
                                                                      'Due Date: ',
                                                                      style: TextStyles.medium(
                                                                          14.sp,
                                                                          fontColor: AppColors
                                                                              .grey929da9))
                                                                  : const SizedBox
                                                                      .shrink(),
                                                              Text(
                                                                  ((widget.type ==
                                                                              DashboardFilter
                                                                                  .expenss)
                                                                          ? res[i]
                                                                              .issueDate
                                                                          : res[i]
                                                                              .dueDate) ??
                                                                      '',
                                                                  style: TextStyles.medium(
                                                                      14.sp,
                                                                      fontColor:
                                                                          AppColors
                                                                              .grey929da9)),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const Separator(
                                                  color: AppColors.d9d9d9,
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16,
                                                          vertical: 8) +
                                                      const EdgeInsets.only(
                                                          top: 8),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          (type == 'Invoice')
                                                              ? (res[i].status ==
                                                                      'Paid')
                                                                  ? greenLabel(
                                                                      label:
                                                                          'Paid')
                                                                  : (res[i].status ==
                                                                          'Unpaid')
                                                                      ? yellowLabel(
                                                                          label:
                                                                              'Unpaid')
                                                                      : redLabel(
                                                                          label:
                                                                              'OverDue')
                                                              // : (type == 'Estimate')
                                                              //     ? (res[i].status ==
                                                              //             'Paid')
                                                              //         ? Container(
                                                              //             height: 25.h,
                                                              //             width: 35,
                                                              //             decoration: BoxDecoration(
                                                              //                 borderRadius:
                                                              //                     BorderRadius.circular(3.59
                                                              //                         .r),
                                                              //                 color: AppColors
                                                              //                     .green
                                                              //                     .withOpacity(
                                                              //                         .15)),
                                                              //             child: Center(
                                                              //               child: Text(
                                                              //                 'Paid',
                                                              //                 style: TextStyles.semiBold(
                                                              //                     13.sp,
                                                              //                     fontColor:
                                                              //                         AppColors().dynamicThemeColor),
                                                              //               ),
                                                              //             ),
                                                              //           )
                                                              //         : Container(
                                                              //             height: 25.h,
                                                              //             width: 55.w,
                                                              //             decoration: BoxDecoration(
                                                              //                 borderRadius:
                                                              //                     BorderRadius.circular(3.59
                                                              //                         .r),
                                                              //                 color: AppColors
                                                              //                     .orange
                                                              //                     .withOpacity(
                                                              //                         .15)),
                                                              //             child: Center(
                                                              //               child: Text(
                                                              //                 'Unpaid',
                                                              //                 style: TextStyles.semiBold(
                                                              //                     13.sp,
                                                              //                     fontColor:
                                                              //                         AppColors.orange),
                                                              //               ),
                                                              //             ))
                                                              : (type ==
                                                                      'Delivery Note')
                                                                  ? res[i].status ==
                                                                          'Delivered'
                                                                      ? Align(
                                                                          alignment: Alignment
                                                                              .centerRight,
                                                                          child: greenLabel(
                                                                              label:
                                                                                  'Delivered'))
                                                                      : Align(
                                                                          alignment: Alignment
                                                                              .centerRight,
                                                                          child: yellowLabel(
                                                                              label:
                                                                                  'Undelivered'))
                                                                  : (type ==
                                                                          'Expense')
                                                                      ? (res[i].status ==
                                                                              'Paid')
                                                                          ? greenLabel(
                                                                              label:
                                                                                  'Paid')
                                                                          : yellowLabel(
                                                                              label:
                                                                                  'Unpaid')
                                                                      : (type ==
                                                                              'Purchase')
                                                                          ? (res[i].status?.toLowerCase() == 'clear')
                                                                              ? greenLabel(label: 'Clear')
                                                                              : yellowLabel(label: 'Unclear')
                                                                          : Container(),
                                                          Gap(8.w),
                                                          Text(
                                                            res[i].issueDate ??
                                                                '',
                                                            style: TextStyles.medium(
                                                                14.sp,
                                                                fontColor:
                                                                    AppColors
                                                                        .c545454),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          InkWell(
                                                              onTap: () {
                                                                if (appController
                                                                    .isUserGuest) {
                                                                  showGuestAlertDailoge();
                                                                } else if (StorageService
                                                                        .getWithoutIAPUsingFeatureCount() <
                                                                    appController
                                                                        .withoutIAPUsingFeatureCount) {
                                                                  FileStoreLocalStorageUtils
                                                                      .shareByWhatsapp(
                                                                          context,
                                                                          res[i].templateUrl ??
                                                                              '',
                                                                          pl);
                                                                  appController
                                                                      .updateUserWithoutUsingIAPFeatureCount();
                                                                } else if (isFree) {
                                                                  FileStoreLocalStorageUtils
                                                                      .shareByWhatsapp(
                                                                          context,
                                                                          res[i].templateUrl ??
                                                                              '',
                                                                          pl);
                                                                } else {
                                                                  if (subActive ??
                                                                      false) {
                                                                    FileStoreLocalStorageUtils.shareByWhatsapp(
                                                                        context,
                                                                        res[i].templateUrl ??
                                                                            '',
                                                                        pl);
                                                                  } else {
                                                                    Get.to(() =>
                                                                        const SendInvoiceIapScreen(
                                                                          page:
                                                                              'Send',
                                                                        ));
                                                                  }
                                                                }
                                                              },
                                                              child: Assets
                                                                  .icons
                                                                  .icWhatsappGray
                                                                  .svg(
                                                                      height:
                                                                          18,
                                                                      width: 18)
                                                                  .paddingAll(
                                                                      7)),
                                                          Gap(5.h),
                                                          InkWell(
                                                              onTap: () {
                                                                if (appController
                                                                    .isUserGuest) {
                                                                  showGuestAlertDailoge();
                                                                } else if (StorageService
                                                                        .getWithoutIAPUsingFeatureCount() <
                                                                    appController
                                                                        .withoutIAPUsingFeatureCount) {
                                                                  FileStoreLocalStorageUtils.shareReport(
                                                                      context,
                                                                      res[i].templateUrl ??
                                                                          '',
                                                                      pl,
                                                                      'Share');
                                                                  appController
                                                                      .updateUserWithoutUsingIAPFeatureCount();
                                                                } else if (isFree) {
                                                                  FileStoreLocalStorageUtils.shareReport(
                                                                      context,
                                                                      res[i].templateUrl ??
                                                                          '',
                                                                      pl,
                                                                      'Share');
                                                                } else {
                                                                  if (subActive ??
                                                                      false) {
                                                                    FileStoreLocalStorageUtils.shareReport(
                                                                        context,
                                                                        res[i].templateUrl ??
                                                                            '',
                                                                        pl,
                                                                        'Share');
                                                                  } else {
                                                                    Get.to(() =>
                                                                        const SendInvoiceIapScreen(
                                                                          page:
                                                                              'Send',
                                                                        ));
                                                                  }
                                                                }
                                                              },
                                                              child: Assets
                                                                  .icons
                                                                  .icShareGray
                                                                  .svg(
                                                                      height:
                                                                          18,
                                                                      width: 18)
                                                                  .paddingAll(
                                                                      7)),
                                                          Gap(5.h),
                                                          InkWell(
                                                              onTap: () {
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
                                                                          res[i].templateUrl ??
                                                                              '',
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
                                                                          res[i].templateUrl ??
                                                                              '',
                                                                      btnType:
                                                                          'Share',
                                                                      pl: pl);
                                                                } else {
                                                                  if (subActive ??
                                                                      false) {
                                                                    FileStoreLocalStorageUtils.printPdf(
                                                                        context:
                                                                            context,
                                                                        reportURL:
                                                                            res[i].templateUrl ??
                                                                                '',
                                                                        btnType:
                                                                            'Share',
                                                                        pl: pl);
                                                                  } else {
                                                                    Get.to(() =>
                                                                        const SendInvoiceIapScreen(
                                                                          page:
                                                                              'Print',
                                                                        ));
                                                                  }
                                                                }
                                                              },
                                                              child: Assets
                                                                  .icons
                                                                  .icPrinterGray
                                                                  .svg(
                                                                      height:
                                                                          18,
                                                                      width: 18)
                                                                  .paddingAll(
                                                                      7)),
                                                          Gap(5.h),
                                                          InkWell(
                                                              onTap: () {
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
                                                                    res[i].templateUrl ??
                                                                        '',
                                                                    pl,
                                                                  );
                                                                  appController
                                                                      .updateUserWithoutUsingIAPFeatureCount();
                                                                } else if (isFree) {
                                                                  FileStoreLocalStorageUtils
                                                                      .openDownloadedFile(
                                                                    context,
                                                                    res[i].templateUrl ??
                                                                        '',
                                                                    pl,
                                                                  );
                                                                } else {
                                                                  if (subActive ??
                                                                      false) {
                                                                    FileStoreLocalStorageUtils
                                                                        .openDownloadedFile(
                                                                      context,
                                                                      res[i].templateUrl ??
                                                                          '',
                                                                      pl,
                                                                    );
                                                                  } else {
                                                                    Get.to(() =>
                                                                        const SendInvoiceIapScreen(
                                                                          page:
                                                                              'Preview',
                                                                        ));
                                                                  }
                                                                }
                                                              },
                                                              child: Assets
                                                                  .icons
                                                                  .icPreviewGray
                                                                  .svg(
                                                                      height:
                                                                          18,
                                                                      width: 18)
                                                                  .paddingAll(
                                                                      7)),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                            ],
                          ),
                        ),
                      ),
                    ),
                    isLoading
                        ? const Align(
                            alignment: Alignment.bottomCenter,
                            child: LinearProgressIndicator(),
                          )
                        : const SizedBox.shrink()
                  ],
                );
              } else {
                getAllTypeWiseData(
                    (widget.type.name == 'Invoice')
                        ? 'invoices'
                        : (widget.type.name == 'Delivery Note')
                            ? 'delivery-notes'
                            : (widget.type.name == 'Expense')
                                ? 'expences'
                                : (widget.type.name == 'Purchase')
                                    ? 'purchases'
                                    : (widget.type.name == 'Estimate')
                                        ? 'estimates'
                                        : 'invoices',
                    '',
                    widget.invType ?? '');
                return const Center(
                    child: SizedBox(
                        height: 40,
                        width: 40,
                        child: CircularProgressIndicator()));
              }
            },
          )),
    );
  }
}
