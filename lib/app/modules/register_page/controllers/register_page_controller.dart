import '../../../../main.dart';
import '../../../utils/firebase_events.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../exports.dart';
import '../../../data/models/user_model.dart';
import '../../../theme/common_widget/common_snack_bar.dart';
import '../../home_page/controllers/home_page_controller.dart';
import '../../login_page/controllers/login_page_controller.dart';

class RegisterPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final formKeyEmailNPasssword = GlobalKey<FormState>();
  final formKeyPhoneNumber = GlobalKey<FormState>();
  FocusNode registerEmailFocus = FocusNode();
  ScrollController scrollController = ScrollController();

  // For Tab
  late TabController tabController;

  final _selectedTab = 0.obs;
  int get selectedTab => _selectedTab.value;
  set selectedTab(int value) => _selectedTab.value = value;

  // for data input
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController phoneNumberController;
  late TextEditingController confirmPasswordController;

  final _showConfirmPassword = true.obs;
  bool get showConfirmPassword => _showConfirmPassword.value;
  set showConfirmPassword(bool value) => _showConfirmPassword.value = value;

  // for Country Pick
  // final _country = Rx<Country?>(null);
  // Country? get country => _country.value;
  // set country(Country? value) => _country.value = value;

  final _showPassword = true.obs;
  bool get showPassword => _showPassword.value;
  set showPassword(bool value) => _showPassword.value = value;

  @override
  void onInit() {
    FirebaseEvents.setFirebaseEvent('Register_Screen', {});
    registerEmailFocus.requestFocus();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      if (tabController.index == 0) {
        selectedTab = 0;
      } else {
        selectedTab = 1;
      }
    });
    // scrollController.addListener(() {
    //   appController.closeKeyboard();
    // });
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    phoneNumberController = TextEditingController();
    super.onInit();
  }

  bool validatePassword(String password) {
    // Regular expression to check if the password contains at least one letter and one digit
    String pattern = r'^(?=.*[a-zA-Z])(?=.*\d)';
    RegExp regExp = RegExp(pattern);
    return regExp.hasMatch(password);
  }

  Future<void> registerButtonClicked(ProgressLoader pl) async {
    /*bool isPassValid = validatePassword(passwordController.text);
    if (isPassValid == false) {
      showSnackBar(
          title: 'Register',
          message: 'Please Enter Single Character & Digit',
          bgColor: AppColors.red);
    } else {*/
    appController.closeKeyboard();
    if (selectedTab == 0) {
      if (formKeyEmailNPasssword.currentState?.validate() == true) {
        // if (!agreed) {
        //   showSnackBar(
        //       title: 'Register',
        //       message: 'Please accept terms and conditions!',bgColor: AppColors.red);
        //   return;
        // }
        FirebaseEvents.setFirebaseEvent('register_now_button_click', {});
        log('Email: ${emailController.text} \nPassword: ${passwordController.text}');
        await pl.show();
        await updateGuestToUser(pl);
        // await registerWithEmail(pl);
      } /*else {
        showSnackBar(
            title: 'Register',
            message: 'Please enter valid data',
            bgColor: AppColors.red);
      }*/
    } else {
      if (phoneNumberController.text.length ==
          appController.country!.example.length) {
        if (formKeyPhoneNumber.currentState?.validate() == false) return;
        // if (!agreed) {
        //   showSnackBar(
        //       title: 'Register',
        //       message: 'Please accept terms and conditions!',
        //       bgColor: AppColors.red);
        //   return;
        // }
        log('Phone: ${phoneNumberController.text}');
        await pl.show();
        await registerWithMobileNumber(pl);
      } else {
        showSnackBar(
            title: 'Register',
            message: 'Please enter your valid phone number',
            bgColor: AppColors.red);
      }
    }
  }

  // }

  Future<void> registerWithEmail(ProgressLoader pl) async {
    try {
      // Get.dialog(const Center(child: CircularProgressIndicator()));
      var res = await AuthRepository.registerWithEmail(
          email: emailController.text, password: passwordController.text);
      // Get.back();
      showSnackBar(
        title: 'Register',
        message: res?.data['message'] ?? 'Registered successfully!',
      );
      await pl.hide();
      FirebaseEvents.setFirebaseEvent('Verification_Screen', {
        'email': emailController.text,
        'from': 'register',
      });

      Get.toNamed(
        Routes.VERIFICATION_PAGE_VIEW,
        arguments: {
          'email': emailController.text,
          'from': 'register',
          'password': passwordController.text,
        },
      );
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Register',
          message: e.response != null
              ? e.response?.data['message'] ?? 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      // Get.back();
      log('$e');
    }
    await pl.hide();
  }

  Future<void> updateGuestToUser(ProgressLoader pl) async {
    try {
      // Get.dialog(const Center(child: CircularProgressIndicator()));
      Response? res = await AuthRepository.updateGuestToUser(
          email: emailController.text,
          password: passwordController.text,
          deviceID: appController.deviceId ?? '');
      // Get.back();
      showSnackBar(
        title: 'Register',
        message: res?.data['message'] ?? 'Registered successfully!',
      );
      await pl.hide();
      FirebaseEvents.setFirebaseEvent('Verification_Screen', {
        'email': emailController.text,
        'from': 'register',
      });

      Get.toNamed(
        Routes.VERIFICATION_PAGE_VIEW,
        arguments: {
          'email': emailController.text,
          'from': 'register',
          'password': passwordController.text,
        },
      );
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Register',
          message: e.response != null
              ? e.response?.data['message'] ?? 'Something went wrong.'
              : 'Something went wrong.',
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      // Get.back();
      log('$e');
    }
    await pl.hide();
  }

  Future<void> registerWithMobileNumber(ProgressLoader pl) async {
    try {
      // Get.dialog(const Center(child: CircularProgressIndicator()));
      var res = await AuthRepository.registerWithMobile(
          mobileNumber: phoneNumberController.text,
          password: passwordController.text);
      // Get.back();
      showSnackBar(
          title: 'Register',
          message: res?.data['message'] ?? 'Registered successfully!');

      Get.toNamed(
        Routes.VERIFICATION_PAGE_VIEW,
        arguments: {
          'phoneNumber': phoneNumberController.text,
          'country': appController.country,
          'from': 'register',
        },
      );
    } on DioException catch (e) {
      // Get.back();
      showSnackBar(
          title: 'Register',
          message: e.response?.data['message'] ?? '',
          bgColor: AppColors.red);
    } catch (e) {
      // Get.back();
      log('$e');
    }
  }

  void loginButtonPressed() async {
    if (Get.isRegistered<LoginPageController>()) {
      FirebaseEvents.setFirebaseEvent(
          'login_screen_register_text_button_click', {});
      Get.back();
    } else {
      FirebaseEvents.setFirebaseEvent(
          'register_screen_login_text_button_click', {});
      Get.toNamed(Routes.LOGIN_PAGE);
    }
    // await Get.offAndToNamed(Routes.LOGIN_PAGE);
    // formKeyEmailNPasssword.currentState?.reset();
  }

  void onGoogleClicked(ProgressLoader pl) async {
    await pl.show();
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn(scopes: [
        'https://www.googleapis.com/auth/userinfo.profile',
        'https://www.googleapis.com/auth/userinfo.email'
      ]).signIn();

      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      var userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      log('userCredential :- ${userCredential.credential}');
      log('email :- ${userCredential.user?.email ?? ""}');
      log('name :- ${userCredential.user?.displayName ?? ""}');
      UsersModel? res = await AuthRepository.loginWithGoogle(
        email: userCredential.user?.email ?? '',
        name: userCredential.user?.displayName ?? 'Google User',
        tokenGoogle: userCredential.credential!.token.toString(),
        deviceId: appController.deviceId ?? '',
      );
      debugPrint('Login Data === ${res?.data}');
      try {
        if (res?.status == true) {
          StorageService.storeToken(res?.data?.token);
          StorageService.saveEmail(res?.data?.user?.email ?? '');
          StorageService.saveUserRole(res?.data?.user?.role ?? '');
          StorageService.saveSelectedBusinessName(
              res?.data?.user?.businesses?.first.name);
          StorageService.saveWithoutIAPUsingFeatureCount(
              res?.data?.user?.withoutIAPUsingFeatureCounts ?? 0);
          log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');
          // Get.snackbar('Login!', res?.message ?? 'Logged in successfully!');
          appController.user = res?.data?.user;
          if (res!.data!.user!.businesses!.isNotEmpty) {
            appController.selectedBusiness = res.data!.user!.businesses!.first;
            log('SELECTED ID - ${appController.selectedBusiness!.id}');
            log(' RES SELECTED ID - ${res.data!.user!.businesses!.first}');
            appController.userBusinessList.addAll(res.data!.user!.businesses!);
            StorageService.saveBusinessId(
                res.data!.user!.businesses!.first.id!);
            if (appController.userBusinessList.isNotEmpty) {
              StorageService.saveIsBusinessCreated(true);
            }
            await pl.hide();
            if (Get.isRegistered<HomePageController>()) {
              HomePageController homeController = Get.find();
              homeController.selectedDashboardTab = DashboardTab.invoice;
              homeController.selectedType = Types.invoice;
              homeController.selectedInvoiceFilter = InvoiceFilter.all;
              homeController.onInit();
            }
            if (res.data?.user?.isSubscribe == true) {
              subActive = true;
              StorageService.saveSubStatus(true);
              if (!appController.onbordingAfterSplash) {
                if (appController.isShowIntroAndIAP) {
                  Get.offAllNamed(Routes.INTRO_SCREEN);
                } else {
                  Get.offAllNamed(Routes.HOME_PAGE);
                }
              } else {
                await Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              if (subActive == false) {
                if (!appController.onbordingAfterSplash) {
                  if (appController.isShowIntroAndIAP) {
                    Get.offAllNamed(Routes.INTRO_SCREEN);
                  } else {
                    Get.offAllNamed(Routes.HOME_PAGE);
                  }
                } else {
                  if (appController.iapScreenIndex == 0) {
                    Get.offAllNamed(
                      Routes.SUBSCRIPTION_PAGE,
                    );
                  } else if (appController.iapScreenIndex == 1) {
                    await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 2) {
                    Get.offAllNamed(Routes.SECOUND_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 3) {
                    Get.offAllNamed(Routes.THIRD_IAP_SCREEN,
                        arguments: 'Login');
                  } else if (appController.iapScreenIndex == 4) {
                    Get.offAllNamed(Routes.FORTH_IAP_SCREEN,
                        arguments: 'Login');
                  } else {
                    Get.offAllNamed(Routes.THIRD_IAP_SCREEN,
                        arguments: 'Login');
                  }
                }
                // if (appController.isShowNewIAP == true) {
                //   await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                //       arguments: 'Login');
                // } else {
                //   Get.toNamed(
                //     Routes.SUBSCRIPTION_PAGE,
                //   );
                // }
              } else {
                if (!appController.onbordingAfterSplash) {
                  if (appController.isShowIntroAndIAP) {
                    Get.offAllNamed(Routes.INTRO_SCREEN);
                  } else {
                    Get.offAllNamed(Routes.HOME_PAGE);
                  }
                } else {
                  await Get.offAllNamed(Routes.HOME_PAGE);
                }
              }
            }
          } else {
            await pl.hide();
            if (StorageService.getIsIntro() == true &&
                !appController.onbordingAfterSplash) {
              if (appController.isShowIntroAndIAP) {
                Get.offAllNamed(Routes.INTRO_SCREEN);
              } else {
                Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
            }
          }
        } else {
          await pl.hide();
          appController.showToast(res?.message ?? '');
        }
      } catch (e) {
        await pl.hide();
        GoogleSignIn().signOut();
        log('Cache Error ${e.toString()}');
        appController.showToast(res?.message ?? '');
      }
    } catch (e) {
      await pl.hide();
      log('exception->$e');
      appController.showToast('Sign In Failed');
    }
    Get.back();
  }

  Future<void> signInWithApple(ProgressLoader pl) async {
    try {
      await pl.show();
      final userCredential =
          await SignInWithApple.getAppleIDCredential(scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ]);

      final oauthCredential = OAuthProvider('apple.com').credential(
          accessToken: userCredential.authorizationCode,
          idToken: userCredential.identityToken);

      final authUser = await FirebaseAuth.instance
          .signInWithCredential(oauthCredential)
          .then(
        (value) async {
          log('=== Firebase Apple Login === ${oauthCredential.appleFullPersonName?.givenName ?? ''} === $value');
        },
      );

      if (oauthCredential.idToken != null) {
        await loginWithAppleApi(pl, oauthCredential.idToken ?? '');
      }

      log('Apple User Details === $authUser $userCredential');
      await pl.hide();
    } catch (e) {
      log('Apple Login Error :===== $e');
      await pl.hide();
    }
  }

  Future<void> loginWithAppleApi(ProgressLoader pl, String token) async {
    try {
      await pl.show();

      UsersModel? res = await AuthRepository.loginWithApple(
        token: token,
        deviceId: appController.deviceId ?? '',
      );
      // Get.back();
      StorageService.storeToken(res?.data?.token);
      StorageService.saveEmail(res?.data?.user?.email ?? '');
      StorageService.saveUserRole(res?.data?.user?.role ?? '');
      StorageService.saveWithoutIAPUsingFeatureCount(
          res?.data?.user?.withoutIAPUsingFeatureCounts ?? 0);
      log('Get withoutIAPUsingFeatureCounts :- ${StorageService.getWithoutIAPUsingFeatureCount()}');

      // Get.snackbar('Login!', res.message ?? 'Logged in successfully!');
      appController.user = res?.data?.user;
      if (res!.data!.user!.businesses!.isNotEmpty) {
        appController.selectedBusiness = res.data!.user!.businesses!.first;
        log('SELECTED ID - ${appController.selectedBusiness!.id}');
        log(' RES SELECTED ID - ${res.data!.user!.businesses!.first}');
        appController.userBusinessList.addAll(res.data!.user!.businesses!);
        StorageService.saveBusinessId(res.data!.user!.businesses!.first.id!);
        if (appController.userBusinessList.isNotEmpty) {
          StorageService.saveIsBusinessCreated(true);
          StorageService.saveSelectedBusinessName(
              res.data?.user?.businesses?.first.name);
        }
        await pl.hide();
        if (Get.isRegistered<HomePageController>()) {
          HomePageController homeController = Get.find();
          homeController.selectedDashboardTab = DashboardTab.invoice;
          homeController.selectedType = Types.invoice;
          homeController.selectedInvoiceFilter = InvoiceFilter.all;
          homeController.onInit();
        }

        if (res.data?.user?.isSubscribe == true) {
          subActive = true;
          StorageService.saveSubStatus(true);
          FirebaseEvents.setFirebaseEvent(
              'login_with_google_home_redirect', {});
          // await Get.offAllNamed(Routes.HOME_PAGE);
          if (!appController.onbordingAfterSplash) {
            if (appController.isShowIntroAndIAP) {
              Get.offAllNamed(Routes.INTRO_SCREEN);
            } else {
              Get.offAllNamed(Routes.HOME_PAGE);
            }
          } else {
            await Get.offAllNamed(Routes.HOME_PAGE);
          }
        } else {
          if (subActive == false) {
            if (!appController.onbordingAfterSplash) {
              if (appController.isShowIntroAndIAP) {
                Get.offAllNamed(Routes.INTRO_SCREEN);
              } else {
                Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              if (appController.iapScreenIndex == 0) {
                Get.offAllNamed(
                  Routes.SUBSCRIPTION_PAGE,
                );
              } else if (appController.iapScreenIndex == 1) {
                await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
                    arguments: 'Login');
              } else if (appController.iapScreenIndex == 2) {
                Get.offAllNamed(Routes.SECOUND_IAP_SCREEN, arguments: 'Login');
              } else if (appController.iapScreenIndex == 3) {
                Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Login');
              } else if (appController.iapScreenIndex == 4) {
                Get.offAllNamed(Routes.FORTH_IAP_SCREEN, arguments: 'Login');
              } else {
                Get.offAllNamed(Routes.THIRD_IAP_SCREEN, arguments: 'Login');
              }
            }
            // if (appController.isShowNewIAP == true) {
            //   await Get.offAllNamed(Routes.NEW_IAP_SCREEN,
            //       arguments: 'Login');
            // } else {
            //   Get.toNamed(
            //     Routes.SUBSCRIPTION_PAGE,
            //   );
            // }
          } else {
            if (!appController.onbordingAfterSplash) {
              if (appController.isShowIntroAndIAP) {
                Get.offAllNamed(Routes.INTRO_SCREEN);
              } else {
                Get.offAllNamed(Routes.HOME_PAGE);
              }
            } else {
              await Get.offAllNamed(Routes.HOME_PAGE);
            }
          }
        }
      } else {
        await pl.hide();
        if (StorageService.getIsIntro() == true &&
            !appController.onbordingAfterSplash) {
          if (appController.isShowIntroAndIAP) {
            Get.offAllNamed(Routes.INTRO_SCREEN);
          } else {
            Get.offAllNamed(Routes.HOME_PAGE);
          }
        } else {
          Get.offAllNamed(Routes.BUSINESS_DETAILS_PAGE);
        }
      }
    } on DioException catch (e) {
      await pl.hide();
      // Get.back();
      showSnackBar(
          title: 'Apple Login!',
          message: e.response?.data['message'],
          bgColor: AppColors.red);
    } catch (e) {
      await pl.hide();
      // Get.back();
      log('$e');
    }
  }
}
