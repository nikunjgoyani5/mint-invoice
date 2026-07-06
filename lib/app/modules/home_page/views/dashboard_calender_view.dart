part of 'home_page_view.dart';

class DashboardCalenderView extends StatefulWidget {
  final bool isQuickReport;
  const DashboardCalenderView({
    super.key,
    required this.isQuickReport,
  });

  @override
  State<DashboardCalenderView> createState() => _DashboardCalenderViewState();
}

class _DashboardCalenderViewState extends State<DashboardCalenderView> {
  RangeSelectionMode rangeSelectionMode = RangeSelectionMode.toggledOn;
  DateTime? rangeStart;
  DateTime? rangeEnd;

  @override
  Widget build(BuildContext context) {
    QuickReportHistoryScreenController quickReportHistoryScreenController =
        Get.put(QuickReportHistoryScreenController());
    return SingleChildScrollView(
      child: GetBuilder<HomePageController>(builder: (controller) {
        return CommonBottomSheet(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Calender',
                style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
              ).paddingOnly(left: 20.w),
              TableCalendar(
                headerVisible: true,
                daysOfWeekHeight: 40.h,
                rowHeight: 80.h,
                rangeStartDay: rangeStart,
                rangeSelectionMode: rangeSelectionMode,
                rangeEndDay: rangeEnd,
                selectedDayPredicate: (day) => isSameDay(null, day),
                focusedDay: DateTime.now(),
                firstDay: DateTime(1990),
                lastDay: DateTime(3000),
                onRangeSelected: (start, end, focusedDay) async {
                  setState(() {
                    rangeStart = start;
                    rangeEnd = end;
                    log('$start, $end');
                    rangeSelectionMode = RangeSelectionMode.toggledOn;
                  });
                  // if (start != null && end != null) {
                  //   Get.back();
                  //   await Navigator.push(
                  //       context,
                  //       MaterialPageRoute(
                  //         builder: (context) => AllTypesInvoiceData(
                  //           type: controller.selectedDashboardFilter,
                  //           startDate: DateFormat('yyyy-MM-dd').format(start),
                  //           endDate: DateFormat('yyyy-MM-dd').format(end),
                  //         ),
                  //       ));
                  // }
                },
                onDaySelected: (selectedDay, focusedDay) async {
                  if (widget.isQuickReport) {
                    Get.back();
                    quickReportHistoryScreenController.selectedDate =
                        DateFormat('yyyy-MM-dd').format(selectedDay);
                    quickReportHistoryScreenController.page = 0;
                    quickReportHistoryScreenController.paginationData(false);
                  } else {
                    Get.back();
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AllTypesInvoiceData(
                            type: controller.selectedDashboardFilter,
                            date:
                                '${selectedDay.year}-${selectedDay.month}-${selectedDay.day}',
                          ),
                        ));
                  }
                },
                calendarStyle: CalendarStyle(
                  rangeHighlightColor: AppColors.green.shade50.withOpacity(0.5),
                  rangeHighlightScale: 5,
                  withinRangeDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.green.shade50.withOpacity(0.5),
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  selectedDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.green.shade50.withOpacity(0.5),
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  rangeStartDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.green.shade50,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  rangeEndDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.green.shade50,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  rangeEndTextStyle:
                      TextStyles.semiBold(18.sp, fontColor: AppColors.black),
                  todayTextStyle:
                      TextStyles.semiBold(18.sp, fontColor: AppColors.green),
                  todayDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.green.shade50.withOpacity(0.5),
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  outsideDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.webBg,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  weekendDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.webBg,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  disabledDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.webBg,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  defaultDecoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: AppColors.webBg,
                      border: Border.all(
                          color: AppColors.grey929da9.withOpacity(0.5),
                          width: 0.2)),
                  weekendTextStyle: TextStyles.semiBold(18.sp,
                      fontColor: AppColors.grey929da9),
                  outsideTextStyle: TextStyles.semiBold(18.sp,
                      fontColor: AppColors.grey929da9),
                  defaultTextStyle: TextStyles.semiBold(18.sp,
                      fontColor: AppColors.grey929da9),
                  rangeStartTextStyle:
                      TextStyles.semiBold(18.sp, fontColor: AppColors.black),
                  isTodayHighlighted: false,
                  cellAlignment: Alignment.center,
                ),
                headerStyle: HeaderStyle(
                  leftChevronIcon: Assets.icons.calenderBackArrow
                      .svg(height: 14, width: 14, color: AppColors.grey929da9),
                  rightChevronIcon: Assets.icons.forwardArrow
                      .svg(height: 14, width: 14, color: AppColors.grey929da9),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                    decoration: BoxDecoration(
                        color: AppColors.webBg,
                        border: Border.all(
                            color: AppColors.grey929da9.withOpacity(0.5),
                            width: 0.2))),
                calendarBuilders: CalendarBuilders(
                  dowBuilder: (context, day) {
                    return Align(
                      alignment: Alignment.center,
                      child: Text(
                        DateFormat.E().format(day),
                        style: TextStyles.medium(16.sp,
                            fontColor: AppColors.black),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20.sp),
                child: CommonButton(
                    onPressed: () async {
                      if (rangeStart != null && rangeEnd != null) {
                        Get.back();
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AllTypesInvoiceData(
                                type: controller.selectedDashboardFilter,
                                startDate: DateFormat('yyyy-MM-dd')
                                    .format(rangeStart ?? DateTime.now()),
                                endDate: DateFormat('yyyy-MM-dd')
                                    .format(rangeEnd ?? DateTime.now()),
                              ),
                            ));
                      } else {
                        showSnackBar(
                          title: 'Calender',
                          message: 'Please Select Start Date and End Date',
                          bgColor: AppColors.red,
                        );
                      }
                    },
                    widget: Text(
                      'Submit',
                      style: TextStyles.semiBold(18.sp,
                          fontColor: AppColors.white),
                    )),
              )
            ],
          ),
        );
      }),
    );
  }
}
