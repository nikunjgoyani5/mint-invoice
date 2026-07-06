import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import '../colors.dart';
import '../text_styles.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.onSubmitted,
    this.borderColor,
    this.textAlign,
    this.hintColor,
    this.onChanged,
    this.validator,
    this.inputFormatters,
    this.height,
    this.autofocus = false,
    this.readOnly = false,
    this.expands = false,
    this.radius,
    this.maxLines = 3,
    this.minLines = 1,
    this.focusNode,
    this.fillColor,
    this.onTap,
    this.errorBorderSide,
    this.focusedErrorBorderSide,
    this.textInputAction,
  });

  final String hintText;
  final int? maxLength;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final bool autofocus;
  final bool readOnly;
  final bool expands;
  final BorderRadius? radius;
  final TextAlign? textAlign;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? hintColor;
  final Color? borderColor;
  final void Function()? onTap;
  final BorderSide? errorBorderSide;
  final BorderSide? focusedErrorBorderSide;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 100),
      child: TextFormField(
        textAlign: textAlign ?? TextAlign.left,
        focusNode: focusNode,
        maxLength: maxLength,
        maxLines: maxLines,
        minLines: minLines,
        expands: expands,
        readOnly: readOnly,
        onTap: onTap,
        autofocus: autofocus,
        inputFormatters: inputFormatters,
        validator: validator,
        onChanged: onChanged,
        obscureText: obscureText,
        onFieldSubmitted: onSubmitted,
        keyboardType: keyboardType,
        controller: controller,
        cursorColor: AppColors().dynamicThemeColor,
        textInputAction: textInputAction ?? TextInputAction.done,
        textCapitalization: keyboardType == TextInputType.emailAddress
            ? TextCapitalization.none
            : TextCapitalization.sentences,
        textAlignVertical: TextAlignVertical.top,
        style: TextStyles.medium(
          17.sp,
        ),
        decoration: InputDecoration(
          counterText: '',
          hintText: hintText,
          hintStyle: TextStyles.medium(
            16.sp,
            fontColor: hintColor ?? AppColors.grey929da9,
          ),
          prefixIcon: prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: prefixIcon,
                )
              : null,
          suffixIcon: suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: suffixIcon,
                )
              : null,
          // contentPadding: const EdgeInsets.all(12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: borderColor ?? const Color(0xffD8DDE3),
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: borderColor ?? const Color(0xffD8DDE3),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: borderColor ?? AppColors().dynamicThemeColor,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: BorderSide(
              color: borderColor ?? AppColors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7.r),
            borderSide: const BorderSide(
              color: AppColors.red,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

/*class CommonTextField extends StatelessWidget {
  const CommonTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.maxLength = 50,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.onSubmitted,
    this.borderColor,
    this.textAlign,
    this.hintColor,
    this.onChanged,
    this.validator,
    this.inputFormatters,
    this.height,
    this.autofocus = false,
    this.readOnly = false,
    this.expands = false,
    this.radius,
    this.maxLines = 3,
    this.minLines = 1,
    this.focusNode,
    this.fillColor,
    this.onTap,
    this.errorBorderSide,
    this.focusedErrorBorderSide,
  });

  final String hintText;
  final int? maxLength;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final bool autofocus;
  final bool readOnly;
  final bool expands;
  final BorderRadius? radius;
  final TextAlign? textAlign;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Color? hintColor;
  final Color? borderColor;
  final void Function()? onTap;
  final BorderSide? errorBorderSide;
  final BorderSide? focusedErrorBorderSide;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: CupertinoTextField(
        textAlign: textAlign ?? TextAlign.left,
        focusNode: focusNode,
        maxLength: maxLength,
        maxLines: maxLines,
        minLines: minLines,
        expands: expands,
        readOnly: readOnly,
        onTap: onTap,
        autofocus: autofocus,
        inputFormatters: inputFormatters,
        // validator: validator,
        onChanged: onChanged,
        obscureText: obscureText,
        // onFieldSubmitted: onSubmitted,
        keyboardType: keyboardType,
        controller: controller,
        cursorColor: AppColors().dynamicThemeColor,
        textInputAction: TextInputAction.done,
        textAlignVertical: TextAlignVertical.top,
        style: TextStyles.medium(
          17.sp,
        ),
        keyboardAppearance: Brightness.light,
        placeholder: hintText,
        placeholderStyle: TextStyles.medium(
          16.sp,
          fontColor: hintColor ?? AppColors.grey929da9,
        ),

        prefix: Padding(
          padding: EdgeInsets.only(left: prefixIcon == null ? 0 : 10),
          child: prefixIcon,
        ),
        suffix: Padding(
          padding: EdgeInsets.only(right: suffixIcon == null ? 0 : 10),
          child: suffixIcon,
        ),
        padding: const EdgeInsets.all(12),
        selectionControls: CupertinoTextSelectionControls(),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7.r),
            border: Border.all(
                width: 1, color: borderColor ?? const Color(0xffD8DDE3))),
        // decoration: InputDecoration(
        //   counterText: '',
        //   border: InputBorder.none,
        //   hintText: hintText,
        //   counter: null,
        //   errorStyle: TextStyles.medium(
        //     16.sp,
        //     fontColor: AppColors.red,
        //   ),
        //   hintStyle: TextStyles.medium(
        //     16.sp,
        //     fontColor: AppColors.grey929da9,
        //   ),
        //   fillColor: fillColor ?? AppColors.f9f9f9,
        //   filled: true,
        //   prefixIcon: prefixIcon,
        //   suffixIcon: suffixIcon,
        //   contentPadding:
        //       EdgeInsets.symmetric(vertical: 18.sp, horizontal: 14.sp),
        //   errorBorder: OutlineInputBorder(
        //     borderRadius: BorderRadius.all(
        //       Radius.circular(8.r),
        //     ),
        //     borderSide: errorBorderSide ?? BorderSide.none,
        //   ),
        //   enabledBorder: OutlineInputBorder(
        //     borderRadius: radius ??
        //         BorderRadius.all(
        //           Radius.circular(8.r),
        //         ),
        //     borderSide: BorderSide.none,
        //   ),
        //   focusedBorder: OutlineInputBorder(
        //     borderRadius: radius ??
        //         BorderRadius.all(
        //           Radius.circular(8.r),
        //         ),
        //     borderSide: BorderSide.none,
        //   ),
        //   focusedErrorBorder: OutlineInputBorder(
        //     borderRadius: radius ??
        //         BorderRadius.all(
        //           Radius.circular(8.r),
        //         ),
        //     borderSide: focusedErrorBorderSide ?? BorderSide.none,
        //   ),
        //   disabledBorder: OutlineInputBorder(
        //     borderRadius: radius ??
        //         BorderRadius.all(
        //           Radius.circular(8.r),
        //         ),
        //     borderSide: BorderSide.none,
        //   ),
        // ),
      ),
    );
  }
}*/

class CommonTextField2 extends StatelessWidget {
  const CommonTextField2(
      {super.key,
      required this.hintText,
      required this.controller,
      this.maxLength,
      this.prefixIcon,
      this.suffixIcon,
      this.keyboardType,
      this.obscureText = false,
      this.onSubmitted,
      this.onChanged,
      this.validator,
      this.inputFormatters,
      this.height,
      this.autofocus = false,
      this.readOnly = false,
      this.expands = false,
      this.radius,
      this.hintColor,
      this.maxLines = 3,
      this.minLines = 1,
      this.focusNode,
      this.fillColor,
      this.onTap,
      this.textAlign = TextAlign.left});

  final String hintText;
  final int? maxLength;
  final TextAlign? textAlign;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Color? hintColor;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final bool autofocus;
  final bool readOnly;
  final bool expands;
  final BorderRadius? radius;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final Color? fillColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      maxLines: maxLines,
      minLines: minLines,
      expands: expands,
      readOnly: readOnly,
      onTap: onTap,
      autofocus: autofocus,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      obscureText: obscureText,
      onFieldSubmitted: onSubmitted,
      keyboardType: keyboardType,
      controller: controller,
      cursorColor: AppColors().dynamicThemeColor,
      textAlign: textAlign!,
      textAlignVertical: TextAlignVertical.top,
      style: TextStyles.medium(
        17.sp,
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hintText,
        counter: null,
        hintStyle: TextStyles.medium(
          16.sp,
          fontColor: hintColor ?? AppColors.grey929da9,
        ),
      ),
    );
  }
}

class CommonPhoneField extends StatelessWidget {
  const CommonPhoneField({
    super.key,
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.inputFormatters,
    this.height,
    this.autofocus = false,
    this.readOnly = false,
    this.radius,
    this.focusNode,
    this.fillColor,
    this.onTap,
    this.errorBorderSide,
    this.focusedErrorBorderSide,
    this.onCountryChanged,
    this.initialCountryCode,
    this.autoValidateMode,
    this.onChanged,
  });

  final String hintText;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(PhoneNumber?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final bool autofocus;
  final bool readOnly;
  final BorderRadius? radius;
  final FocusNode? focusNode;
  final Color? fillColor;
  final void Function()? onTap;
  final BorderSide? errorBorderSide;
  final BorderSide? focusedErrorBorderSide;
  final Function(Country)? onCountryChanged;
  final String? initialCountryCode;
  final AutovalidateMode? autoValidateMode;
  final void Function(PhoneNumber)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: IntlPhoneField(
        onChanged: onChanged,
        autovalidateMode:
            autoValidateMode ?? AutovalidateMode.onUserInteraction,
        onCountryChanged: onCountryChanged,
        initialCountryCode: initialCountryCode ?? 'IN',
        inputFormatters: inputFormatters,
        validator: validator,
        keyboardType: keyboardType ?? TextInputType.phone,
        controller: controller,
        cursorColor: AppColors().dynamicThemeColor,
        textInputAction: TextInputAction.done,
        textAlignVertical: TextAlignVertical.top,
        style: TextStyles.medium(
          17.sp,
        ),
        onSubmitted: (p0) {
          log('Done');
        },
        pickerDialogStyle: PickerDialogStyle(
          width: MediaQuery.of(context).size.width - 30,
          padding: const EdgeInsets.all(8.0),
          countryCodeStyle: TextStyles.semiBold(16.sp),
          countryNameStyle: TextStyles.semiBold(16.sp),
          backgroundColor: AppColors.white,
          listTileDivider: const Divider(
            color: AppColors.grayDividerColor,
          ),
          searchFieldInputDecoration: InputDecoration(
            labelText: 'Search country',
            hintStyle: TextStyles.medium(
              16.sp,
              fontColor: AppColors.grey929da9,
            ),
            labelStyle: TextStyles.medium(
              16.sp,
              fontColor: AppColors.grey929da9,
            ),
          ),
        ),
        dropdownTextStyle: TextStyles.medium(16.sp),
        decoration: InputDecoration(
          counterText: '',
          border: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xffD8DDE3))),
          hintText: hintText,
          counter: null,
          errorStyle: TextStyles.medium(
            16.sp,
            fontColor: AppColors.red,
          ),
          hintStyle: TextStyles.medium(
            16.sp,
            fontColor: AppColors.grey929da9,
          ),
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.sp, horizontal: 14.sp),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
            borderSide: errorBorderSide ?? BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: radius ??
                  BorderRadius.all(
                    Radius.circular(8.r),
                  ),
              borderSide: const BorderSide(
                width: 1,
                color: Color(0xffD8DDE3),
              )),
          focusedBorder: OutlineInputBorder(
            borderRadius: radius ??
                BorderRadius.all(
                  Radius.circular(8.r),
                ),
            borderSide: const BorderSide(
              width: 1,
              color: Color(0xffD8DDE3),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: radius ??
                BorderRadius.all(
                  Radius.circular(8.r),
                ),
            borderSide: focusedErrorBorderSide ?? BorderSide.none,
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: radius ??
                BorderRadius.all(
                  Radius.circular(8.r),
                ),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class CommonTextFieldIos extends StatelessWidget {
  const CommonTextFieldIos({
    super.key,
    required this.hintText,
    required this.controller,
    this.maxLength /* = 50*/,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.onSubmitted,
    this.onChanged,
    this.validator,
    this.inputFormatters,
    this.height,
    this.autofocus = false,
    this.readOnly = false,
    this.expands = false,
    this.radius,
    this.maxLines = 3,
    this.minLines = 1,
    this.focusNode,
    this.fillColor,
    this.onTap,
    this.errorBorderSide,
    this.focusedErrorBorderSide,
  });

  final String hintText;
  final int? maxLength;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? height;
  final bool autofocus;
  final bool readOnly;
  final bool expands;
  final BorderRadius? radius;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final Color? fillColor;
  final void Function()? onTap;
  final BorderSide? errorBorderSide;
  final BorderSide? focusedErrorBorderSide;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: CupertinoTextField(
        focusNode: focusNode,
        maxLength: maxLength,
        maxLines: maxLines,
        minLines: minLines,
        expands: expands,
        readOnly: readOnly,
        onTap: onTap,
        autofocus: autofocus,
        inputFormatters: inputFormatters,
        // validator: validator,
        onChanged: onChanged,
        obscureText: obscureText,
        onSubmitted: onSubmitted,
        keyboardType: keyboardType,
        controller: controller,
        textCapitalization: TextCapitalization.sentences,
        cursorColor: AppColors().dynamicThemeColor,
        textInputAction: TextInputAction.done,
        textAlignVertical: TextAlignVertical.top,
        style: TextStyles.medium(
          17.sp,
        ),
        placeholder: hintText,
        placeholderStyle: TextStyles.medium(
          19.sp,
          fontColor: AppColors.grey929da9,
        ),
        prefix: prefixIcon,
        suffix: suffixIcon,
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
