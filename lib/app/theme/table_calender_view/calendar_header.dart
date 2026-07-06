// Copyright 2019 Aleksander Woźniak
// SPDX-License-Identifier: Apache-2.0

import '../../../exports.dart';
import 'custom_icon_button.dart';

import 'header_style.dart';
import 'utils.dart';

class CalendarHeader extends StatelessWidget {
  final dynamic locale;
  final DateTime focusedMonth;
  final CalendarFormat calendarFormat;
  final HeaderStyle headerStyle;
  final VoidCallback onLeftChevronTap;
  final VoidCallback onRightChevronTap;
  final VoidCallback onHeaderTap;
  final VoidCallback onHeaderLongPress;
  final ValueChanged<CalendarFormat> onFormatButtonTap;
  final Map<CalendarFormat, String> availableCalendarFormats;
  final DayBuilder? headerTitleBuilder;

  const CalendarHeader({
    super.key,
    this.locale,
    required this.focusedMonth,
    required this.calendarFormat,
    required this.headerStyle,
    required this.onLeftChevronTap,
    required this.onRightChevronTap,
    required this.onHeaderTap,
    required this.onHeaderLongPress,
    required this.onFormatButtonTap,
    required this.availableCalendarFormats,
    this.headerTitleBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final text = headerStyle.titleTextFormatter?.call(focusedMonth, locale) ??
        DateFormat.yMMMM(locale).format(focusedMonth);

    List<String> splitedText = text.split(' ');

    return Column(
      children: [
        Container(
          decoration: headerStyle.decoration,
          margin: headerStyle.headerMargin,
          padding: headerStyle.headerPadding,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (headerStyle.leftChevronVisible)
                CustomIconButton(
                  icon: headerStyle.leftChevronIcon,
                  onTap: onLeftChevronTap,
                  margin: headerStyle.leftChevronMargin,
                  padding: headerStyle.leftChevronPadding,
                ),
              headerTitleBuilder?.call(context, focusedMonth) ??
                  GestureDetector(
                    onTap: onHeaderTap,
                    onLongPress: onHeaderLongPress,
                    child: Text(
                      '${splitedText[0]} ',
                      style: TextStyles.semiBold(18.sp,
                          fontColor: AppColors().dynamicThemeColor),
                      textAlign: headerStyle.titleCentered
                          ? TextAlign.center
                          : TextAlign.start,
                    ),
                  ),
              headerTitleBuilder?.call(context, focusedMonth) ??
                  GestureDetector(
                    onTap: onHeaderTap,
                    onLongPress: onHeaderLongPress,
                    child: Text(
                      splitedText[1],
                      style: TextStyles.semiBold(18.sp,
                          fontColor: AppColors.grey929da9),
                      textAlign: headerStyle.titleCentered
                          ? TextAlign.center
                          : TextAlign.start,
                    ),
                  ),
              // if (headerStyle.formatButtonVisible &&
              //     availableCalendarFormats.length > 1)
              //   Padding(
              //     padding: const EdgeInsets.only(left: 8.0),
              //     child: FormatButton(
              //       onTap: onFormatButtonTap,
              //       availableCalendarFormats: availableCalendarFormats,
              //       calendarFormat: calendarFormat,
              //       decoration: headerStyle.formatButtonDecoration,
              //       padding: headerStyle.formatButtonPadding,
              //       textStyle: headerStyle.formatButtonTextStyle,
              //       showsNextFormat: headerStyle.formatButtonShowsNext,
              //     ),
              //   ),
              if (headerStyle.rightChevronVisible)
                CustomIconButton(
                  icon: headerStyle.rightChevronIcon,
                  onTap: onRightChevronTap,
                  margin: headerStyle.rightChevronMargin,
                  padding: headerStyle.rightChevronPadding,
                ),
            ],
          ),
        ),
        if (headerStyle.headerWidget != null) headerStyle.headerWidget!
      ],
    );
  }
}
