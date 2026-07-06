import 'dart:math';
import 'dart:ui';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl_phone_field/countries.dart';
import 'app/data/connectivity_check/connectivity.dart';
import 'app/data/firebase_config.dart' show firebaseRemoteConfigService;
import 'app/service/in_app_purchase_rc.dart';
import 'app/service/notification_services/local_notification_service.dart';
import 'app/utils/app_state.dart';
import 'app/utils/firebase_events.dart';
import 'app/utils/user_free_session.dart';
import 'exports.dart';
import 'firebase_options.dart';

bool? subActive;
bool isFree = false;
final FacebookAppEvents facebookAppEvents = FacebookAppEvents();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LocalNotificationService.initTimeZones();
  await _initializeGetStorage();
  await LocalNotificationService.initNotifications();
  await _initializeFirebase();
  // Start the app immediately
  runApp(const MyApp());

  // Initialize Firebase, Crashlytics, and other services in the background
  Future.wait([
    _initialPackages(),
    _listenToAppLifecycle(),
  ]);
}

Future<void> _initializeFirebase() async {
  try {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await networkConnectionServices.initConnectivityListener();
    await firebaseRemoteConfigService.initializeConfig();
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  } on PlatformException catch (e) {
    if (e.message?.contains('Location services are disabled') == true) {
      debugPrint(
          'Location services are disabled, continuing without Crashlytics');
    } else {
      debugPrint('Crashlytics Error ${e.toString()}');
    }
  } catch (e) {
    debugPrint('Crashlytics Error ${e.toString()}');
  }
}

Future<void> _initializeGetStorage() async {
  await GetStorage.init();
}

Future<void> _listenToAppLifecycle() async {
  appLifecycleReactor.listenToAppStateChanges();
}

Future<void> _initialPackages() async {
  MobileAds.instance.initialize();
  RevenueCatService.initRevenueCat();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    ApiController.init();
    initializeDateFormatting();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 990),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1),
          child: GetMaterialApp(
            navigatorKey: navigatorKey,
            navigatorObservers: [FirebaseEvents.observer],
            debugShowCheckedModeBanner: false,
            title: 'Mint Invoices',
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            localizationsDelegates: const [S.delegate],
            supportedLocales: S.delegate.supportedLocales,
            onInit: () {
              // Get.put(PrivacyPageController());
              Get.put(AppController(), permanent: true);
              Get.put(ThemeController(), permanent: true);
            },
            theme: ThemeData(
                useMaterial3: true,
                platform: TargetPlatform.iOS,
                brightness: Brightness.light,
                colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors().dynamicThemeColor,
                    brightness: Brightness.light),
                scaffoldBackgroundColor: AppColors.white,
                appBarTheme:
                    const AppBarTheme(backgroundColor: AppColors.white),
                fontFamily: StorageService.getfontStyle(),
                textSelectionTheme: TextSelectionThemeData(
                  selectionHandleColor: AppColors().dynamicThemeColor,
                ),
                checkboxTheme: const CheckboxThemeData(
                  fillColor: MaterialStatePropertyAll(AppColors.white),
                  side: BorderSide(
                    color: AppColors.grey929da9,
                  ),
                ),
                progressIndicatorTheme: ProgressIndicatorThemeData(
                  color: AppColors().dynamicThemeColor,
                ),
                dialogBackgroundColor: AppColors.white,
                dialogTheme: const DialogTheme(
                  backgroundColor: AppColors.white,
                ),
                scrollbarTheme: ScrollbarThemeData(
                  thumbColor: MaterialStateColor.resolveWith(
                    (states) => AppColors().dynamicThemeColor,
                  ),
                )),
          ),
          /* child: GetCupertinoApp(
              debugShowCheckedModeBanner: false,
              title: 'Mint Invoices',
              initialRoute: AppPages.INITIAL,
              getPages: AppPages.routes,
              localizationsDelegates: const [S.delegate],
              supportedLocales: S.delegate.supportedLocales,
              onInit: () {
                // Get.put(PrivacyPageController());
                Get.put(AppController(), permanent: true);
                Get.put(ThemeController(), permanent: true);
              },
              theme: const CupertinoThemeData(
                primaryColor: AppColors().dynamicThemeColor,
                applyThemeToAll: true,
                brightness: Brightness.light,
                textTheme: CupertinoTextThemeData(
                  primaryColor: AppColors().dynamicThemeColor,
                ),
                scaffoldBackgroundColor: AppColors.white,
              )),*/
        );
      },
    );
  }
}

Color getRandomColor() {
  Random random = Random();
  return Color.fromRGBO(
    random.nextInt(150),
    random.nextInt(150),
    random.nextInt(150),
    1,
  );
}

const allCountries = countries;
