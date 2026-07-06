// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Login Account`
  String get loginAccount {
    return Intl.message(
      'Login Account',
      name: 'loginAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email`
  String get enterYourEmail {
    return Intl.message(
      'Enter your email',
      name: 'enterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get pleaseEnterYourEmail {
    return Intl.message(
      'Please enter your email',
      name: 'pleaseEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get pleaseEnterAValidEmail {
    return Intl.message(
      'Please enter a valid email',
      name: 'pleaseEnterAValidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Please enter a password`
  String get pleaseEnterAPassword {
    return Intl.message(
      'Please enter a password',
      name: 'pleaseEnterAPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a password with at least 8 characters`
  String get pleaseEnterAPasswordWithAtLeast8Characters {
    return Intl.message(
      'Please enter a password with at least 8 characters',
      name: 'pleaseEnterAPasswordWithAtLeast8Characters',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Send OTP`
  String get sendOtp {
    return Intl.message('Send OTP', name: 'sendOtp', desc: '', args: []);
  }

  /// `Don’t have an account? `
  String get dontHaveAnAccount {
    return Intl.message(
      'Don’t have an account? ',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Register Now!`
  String get register {
    return Intl.message('Register Now!', name: 'register', desc: '', args: []);
  }

  /// `Register Account`
  String get registerAccount {
    return Intl.message(
      'Register Account',
      name: 'registerAccount',
      desc: '',
      args: [],
    );
  }

  /// `Hello, welcome!`
  String get helloWelcome {
    return Intl.message(
      'Hello, welcome!',
      name: 'helloWelcome',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a confirm password`
  String get pleaseEnterAConfirmPassword {
    return Intl.message(
      'Please enter a confirm password',
      name: 'pleaseEnterAConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered email below to receive OTP`
  String get enterYourRegisteredEmailBelowToReceivePasswordResetInstruction {
    return Intl.message(
      'Enter your registered email below to receive OTP',
      name: 'enterYourRegisteredEmailBelowToReceivePasswordResetInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirmNewPassword {
    return Intl.message(
      'Confirm New Password',
      name: 'confirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password is not matches`
  String get confirmNewPasswordIsNotMatches {
    return Intl.message(
      'Confirm new password is not matches',
      name: 'confirmNewPasswordIsNotMatches',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get oldPassword {
    return Intl.message(
      'Old Password',
      name: 'oldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Verify Email Address`
  String get verifyEmailAddress {
    return Intl.message(
      'Verify Email Address',
      name: 'verifyEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Verify Phone Number`
  String get verifyPhoneNumber {
    return Intl.message(
      'Verify Phone Number',
      name: 'verifyPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message('Verify', name: 'verify', desc: '', args: []);
  }

  /// `Enter the verification code we just sent on your`
  String get enterTheVerificationCodeWeJustSentOnYour {
    return Intl.message(
      'Enter the verification code we just sent on your',
      name: 'enterTheVerificationCodeWeJustSentOnYour',
      desc: '',
      args: [],
    );
  }

  /// `RESEND`
  String get resend {
    return Intl.message('RESEND', name: 'resend', desc: '', args: []);
  }

  /// `Edit Email Address`
  String get editEmailAddress {
    return Intl.message(
      'Edit Email Address',
      name: 'editEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Edit Phone Number`
  String get editPhoneNumber {
    return Intl.message(
      'Edit Phone Number',
      name: 'editPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enterYourPhoneNumber {
    return Intl.message(
      'Enter your phone number',
      name: 'enterYourPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Please check your password and confirm password`
  String get pleaseCheckYourPasswordAndConfirmPassword {
    return Intl.message(
      'Please check your password and confirm password',
      name: 'pleaseCheckYourPasswordAndConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered phone number below to receive OTP`
  String get enterYourRegisteredPhoneNumberBelowToReceiveOtp {
    return Intl.message(
      'Enter your registered phone number below to receive OTP',
      name: 'enterYourRegisteredPhoneNumberBelowToReceiveOtp',
      desc: '',
      args: [],
    );
  }

  /// `Business Details`
  String get businessDetails {
    return Intl.message(
      'Business Details',
      name: 'businessDetails',
      desc: '',
      args: [],
    );
  }

  /// `What is the size of your Business?`
  String get whatIsTheSizeOfYourBusiness {
    return Intl.message(
      'What is the size of your Business?',
      name: 'whatIsTheSizeOfYourBusiness',
      desc: '',
      args: [],
    );
  }

  /// `What is the annual revenue of your business?`
  String get whatIsTheAnnualRevenueOfYourBusiness {
    return Intl.message(
      'What is the annual revenue of your business?',
      name: 'whatIsTheAnnualRevenueOfYourBusiness',
      desc: '',
      args: [],
    );
  }

  /// `Upload your business logo`
  String get uploadYourBusinessLogo {
    return Intl.message(
      'Upload your business logo',
      name: 'uploadYourBusinessLogo',
      desc: '',
      args: [],
    );
  }

  /// `Select a template`
  String get selectATemplate {
    return Intl.message(
      'Select a template',
      name: 'selectATemplate',
      desc: '',
      args: [],
    );
  }

  /// `Information collected will be used for your invoice, can be edited later.`
  String get informationCollectedWillBeUsedForYourInvoiceCanBe {
    return Intl.message(
      'Information collected will be used for your invoice, can be edited later.',
      name: 'informationCollectedWillBeUsedForYourInvoiceCanBe',
      desc: '',
      args: [],
    );
  }

  /// `Number of Employees`
  String get numberOfEmployees {
    return Intl.message(
      'Number of Employees',
      name: 'numberOfEmployees',
      desc: '',
      args: [],
    );
  }

  /// `Number of Revenue Amount`
  String get numberOfRevenueAmount {
    return Intl.message(
      'Number of Revenue Amount',
      name: 'numberOfRevenueAmount',
      desc: '',
      args: [],
    );
  }

  /// `Make your invoice look professional and branded.`
  String get makeYourInvoiceLookProfessionalAndBranded {
    return Intl.message(
      'Make your invoice look professional and branded.',
      name: 'makeYourInvoiceLookProfessionalAndBranded',
      desc: '',
      args: [],
    );
  }

  /// `Choose from professionally crafted Templates that align with your brand.`
  String get chooseFromProfessionallyCraftedTemplatesThatAlignWithYourBrand {
    return Intl.message(
      'Choose from professionally crafted Templates that align with your brand.',
      name: 'chooseFromProfessionallyCraftedTemplatesThatAlignWithYourBrand',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get aContinue {
    return Intl.message('Continue', name: 'aContinue', desc: '', args: []);
  }

  /// `Business Name`
  String get businessName {
    return Intl.message(
      'Business Name',
      name: 'businessName',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter a Business Name`
  String get pleaseEnterABusinessName {
    return Intl.message(
      'Please Enter a Business Name',
      name: 'pleaseEnterABusinessName',
      desc: '',
      args: [],
    );
  }

  /// `Industry`
  String get industry {
    return Intl.message('Industry', name: 'industry', desc: '', args: []);
  }

  /// `Please Enter an Industry`
  String get pleaseEnterAnIndustry {
    return Intl.message(
      'Please Enter an Industry',
      name: 'pleaseEnterAnIndustry',
      desc: '',
      args: [],
    );
  }

  /// `Use My Current Location`
  String get useMyCurrentLocation {
    return Intl.message(
      'Use My Current Location',
      name: 'useMyCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Street Address`
  String get streetAddress {
    return Intl.message(
      'Street Address',
      name: 'streetAddress',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter a Street Address`
  String get pleaseEnterAStreetAddress {
    return Intl.message(
      'Please Enter a Street Address',
      name: 'pleaseEnterAStreetAddress',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Please Enter a city`
  String get pleaseEnterACity {
    return Intl.message(
      'Please Enter a city',
      name: 'pleaseEnterACity',
      desc: '',
      args: [],
    );
  }

  /// `Postal Code`
  String get postalCode {
    return Intl.message('Postal Code', name: 'postalCode', desc: '', args: []);
  }

  /// `Postal Code (395006)`
  String get postalCode395006 {
    return Intl.message(
      'Postal Code (395006)',
      name: 'postalCode395006',
      desc: '',
      args: [],
    );
  }

  /// `Please Enter a Postal Code`
  String get pleaseEnterAPostalCode {
    return Intl.message(
      'Please Enter a Postal Code',
      name: 'pleaseEnterAPostalCode',
      desc: '',
      args: [],
    );
  }

  /// `State`
  String get state {
    return Intl.message('State', name: 'state', desc: '', args: []);
  }

  /// `Please Enter a State`
  String get pleaseEnterAState {
    return Intl.message(
      'Please Enter a State',
      name: 'pleaseEnterAState',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `Please Enter a Country`
  String get pleaseEnterACountry {
    return Intl.message(
      'Please Enter a Country',
      name: 'pleaseEnterACountry',
      desc: '',
      args: [],
    );
  }

  /// `Revenue Currency`
  String get revenueCurrency {
    return Intl.message(
      'Revenue Currency',
      name: 'revenueCurrency',
      desc: '',
      args: [],
    );
  }

  /// `Indian Rupee`
  String get indianRupee {
    return Intl.message(
      'Indian Rupee',
      name: 'indianRupee',
      desc: '',
      args: [],
    );
  }

  /// `Choose Photo`
  String get choosePhoto {
    return Intl.message(
      'Choose Photo',
      name: 'choosePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Business Details added successfully!`
  String get businessDetailsAddedSuccessfully {
    return Intl.message(
      'Business Details added successfully!',
      name: 'businessDetailsAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Haven't Receive a code?`
  String get haventReceiveACode {
    return Intl.message(
      'Haven\'t Receive a code?',
      name: 'haventReceiveACode',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
