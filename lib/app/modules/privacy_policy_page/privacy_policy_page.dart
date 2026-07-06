import 'package:url_launcher/url_launcher.dart';

import '../../../exports.dart';
import '../../utils/firebase_events.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  @override
  void initState() {
    FirebaseEvents.setFirebaseEvent('privacy_policy_screen', {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Center(child: Assets.icons.backArrow.svg()),
        ),
        title: Text(
          'Privacy Policy',
          style: TextStyles.semiBold(
            20.sp,
            fontColor: AppColors.blueShade2nd,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy policy',
                style: TextStyles.bold(
                  24.sp,
                  fontColor: AppColors.black,
                ),
              ),
              Gap(10.h),
              descriptionText(
                  'Mint Invoice we recognize the significance of privacy. This Privacy Policy applies to this app under the publisher name of.  "Video Downloader And Story Art" We have created this Policy to explain our privacy practices so you can understand what information about you is collected, used, and disclosed. We collect information from you in order to provide corresponding service and better user experience. With your consent to this Privacy Policy, your usage, statistics, and input while using our apps will be collected. '),
              Gap(20.h),
              descriptionText(
                  'Mint Invoice "we", "us", "our" is committed to maintaining customer privacy through an ethical performance culture that is based on trust, simplicity and confidence. It is one of  "Video Downloader And Story Art" core principles to secure customer information while using our mobile applications ("products"), and provide privacy protection that is critical in maintaining trust and providing better services.'),
              Gap(20.h),
              descriptionText(
                  'By installing and using our apps, you agree to this privacy policy and give an explicit and informed consent to the processing. If you do not agree, please do not install and use the app. Privacy Policy for Mint Invoice - Mobile Applications. '),
              Gap(20.h),
              titleText('Information We Collect'),
              Gap(5.h),
              descriptionText(
                  'Non-personal Identification Information: We may collect non-personal identification information about installed applications, application usage information, and device information.'),
              Gap(20.h),
              descriptionText(
                  'Information You Provide: For example, when you give us your opinions about our application and services via our feedback channel, such as your email address and name.'),
              Gap(20.h),
              descriptionText(
                  'Personal Information: We may collect personal information from our users to provide you with a personalized, useful, and efficient experience. The categories of information we collect can include social network personal information and device gallery pictures.'),
              Gap(20.h),
              titleText('How We Use Collected Information'),
              Gap(5.h),
              descriptionText(
                  'We may use your information only to serve you better as described below:'),
              Gap(20.h),
              descriptionText(
                  'To help develop our service: We may use non-personal information to provide, maintain, improve, and develop our services'),
              Gap(20.h),
              descriptionText('To personalize user experience.'),
              Gap(20.h),
              descriptionText(
                  'We may collect your non-personal information and use it for market and promotion purposes, for example, to promote or recommend more relevant apps to you.'),
              Gap(20.h),
              descriptionText(
                  'We use this information to operate, maintain, and provide you with the features and functionality of our apps, as well as to communicate directly with you, such as to send you email messages and push notifications. We may also send you service-related emails or messages (e.g., account verification, order confirmations, changes or updates to features of our apps, technical and security notices).'),
              Gap(20.h),
              descriptionText('Retention of Your Information'),
              Gap(20.h),
              descriptionText(
                  'We retain personal information for as long as necessary to provide our services or fulfill the original or directly related purpose for which such information was collected, or for other business purposes such as complying with our legal obligations, resolving disputes, and enforcing our agreements. We are required by law to keep some types of information for certain periods of time (e.g. statute of limitations). If your personal information is no longer necessary for the legal or business purposes for which it is processed, we will generally destroy or anonymize that information.'),
              Gap(20.h),
              titleText('How We Share Your Information'),
              Gap(5.h),
              descriptionText(
                  'We never sell any personal information to third parties, although it may be shared only when necessary to perform a legitimate business function.'),
              Gap(20.h),
              descriptionText(
                  'We may share your necessary personal information data with third-party service providers to help us deliver and improve products, services, marketing, push/deliver notification bar messages, and help you to share content to third-party media websites, log in through a third-party account, and other legitimate business functions. We will confirm on what basis each third-party will use your personal information and we will ensure that there are adequate safeguards and processes in place to protect your personal data.'),
              Gap(20.h),
              descriptionText(
                  'We will disclose or transfer your Information, only if required to do so by law, or we have acquired consent from you, or in the good faith belief that any such action is necessary to: (a) comply with any legal requirements or comply with the legal process served on us or the Platforms; (b) protect and defend the rights or property of us; and (c) act under exigent circumstances to protect the personal safety of our users, or the general public.'),
              Gap(20.h),
              descriptionText(
                  'We will not share, transfer, or disclose your personal information in a way of violates this Policy or applicable laws. In the event of a transfer of information that may result from a possible merger, division, acquisition, asset sale, or bankruptcy liquidation by us, we will require the successor to protect your personal information in accordance with laws, regulations, and standards not lower than those set forth in this Policy.'),
              Gap(20.h),
              titleText('How We Protect Your Information'),
              Gap(3.h),
              descriptionText(
                  'We are committed to ensuring that your personal information is secure. In order to prevent unauthorized access, disclosure or other similar risks, we have put in place reasonable physical, electronic and managerial procedures to safeguard and secure the information we collect from your use of our services on the Platforms. We will use all reasonable efforts to safeguard your personal information.'),
              Gap(20.h),
              descriptionText(
                  'We review our strategies and update as necessary to meet our business needs, changes in technology, and regulatory requirements. These measures include, but are not limited to, technical and organizational security policies and procedures, security controls and employee training.'),
              Gap(20.h),
              descriptionText(
                  'If we become aware of any breach that affects the security of your personal information, we will provide you with notice as required by applicable laws. By using the Platforms, you agree to accept notice electronically.'),
              Gap(20.h),
              titleText('How Your Information May Be Disclosed'),
              Gap(5.h),
              descriptionText(
                  'Personal Information: We do not store personal information and therefore we do not disclose your personal information.'),
              Gap(20.h),
              descriptionText(
                  'Non-personal Information: We do not combine non-personal information with personal information (such as combining your name with your unique user device number). We may disclose your non-personal information for promotional purposes to our trusted partners who shall comply with this privacy policy and the relevant privacy laws.'),
              Gap(20.h),
              titleText('Sensitive Information'),
              Gap(5.h),
              descriptionText(
                  'We ask that you do not send us or disclose any sensitive personal information (e.g., information related to racial or ethnic origin, political opinions, religion or other beliefs, health, sexual orientation, criminal background, or membership in past organizations, including trade union memberships) on or through an application, the services, the site, or otherwise to us.'),
              Gap(20.h),
              titleText('Information We Get from Your Use of Our Services'),
              Gap(5.h),
              descriptionText(
                  'Unique Application Numbers: Certain services include a unique application number. This number and information about your installation (for example, the operating system type and application version number) may be sent to us.'),
              Gap(20.h),
              descriptionText(
                  'Device Information: Device-specific information such as your hardware model and operating system version.'),
              Gap(20.h),
              descriptionText(
                  'Anonymous Identifiers: We use anonymous identifiers when you interact with services such as advertising services and others.'),
              Gap(20.h),
              titleText('Third-Party Sites'),
              Gap(5.h),
              descriptionText(
                  'In general, the applications, the services, and the site access third-party information through application interfaces. We may provide links to third-party web as a service to our users. The site may also carry advertisements from other companies. When you click on links of third parties in an application, the services, or the site, you may leave the application, the services, or the site. Some of these third-party sites may be co-branded with our name/logo or our affiliated entity\'s name/logo, even though they are not operated or maintained by us. This Policy does not address, and we are not responsible for, the privacy practices of websites operated by third parties, whether they are linked to or otherwise accessible from an application, the services, or the site. The inclusion of a link or accessibility of third-party websites does not imply endorsement of such third-party websites by us.'),
              Gap(20.h),
              titleText('Advertisement in Application'),
              Gap(5.h),
              descriptionText(
                  'We use advertisements in our applications. There could be errors in the programming, and sometimes programming errors may cause unwanted side effects.'),
              Gap(20.h),
              titleText('Non-personal Information'),
              Gap(5.h),
              descriptionText(
                  'We may collect and use non-personal information in the following circumstances. To have a better understanding of user behavior, solve problems in products and services, and improve our products, services, and advertising, we may collect non-personal information such as installed application name and package name, the data of install, frequency of use, country, equipment, and channel.'),
              Gap(20.h),
              titleText('Users with Whom You Share Your Information'),
              Gap(5.h),
              descriptionText(
                  'We cannot control the actions of other users with whom you share your information. We cannot, and do not, control the information you share with other users using an application, the services, or the site (including via forums) or how such other users will use or share such information. We are not responsible for third-party circumvention of our security measures.'),
              Gap(20.h),
              titleText('Minor’s/Children’s Privacy'),
              Gap(5.h),
              descriptionText(
                  'We consider it the responsibility of parents to monitor their children’s use of our products and services. We do not knowingly collect personally identifiable information from children.'),
              Gap(20.h),
              descriptionText(
                  'It is our policy not to require personal information from minors or offer to send any promotional materials to persons in that category. We do not seek or intend to seek to receive any personal information from minors. Should a parent or guardian have reasons to believe that a minor has provided us with personal information without their prior consent, please contact us to ensure that the personal information is removed and the minor unsubscribes from any of our applicable services.'),
              Gap(20.h),
              titleText('Security'),
              Gap(5.h),
              descriptionText(
                  'We are very concerned about safeguarding the confidentiality of your information. We do not collect personal information, and we employ administrative, physical, and electronic measures designed to protect your non-personal information from unauthorized access and use. Please be aware that no security measures we take to protect your information are absolutely guaranteed to avoid unauthorized access or use of your non-personal information which is impenetrable.'),
              Gap(20.h),
              titleText('Contacting Us / Report Any Violations'),
              Gap(5.h),
              descriptionText(
                  'If you have any questions or comments about this Policy or our privacy practices, or to report any violations of the Policy or abuse of an application, the services, or the site, please contact us at '),
              GestureDetector(
                onTap: () async {
                  final Uri emailLaunchUri = Uri(
                    scheme: 'mailto',
                    path: 'contact.mintinvoices@gmail.com',
                  );
                  if (await canLaunchUrl(emailLaunchUri)) {
                    await launchUrl(emailLaunchUri);
                  } else {
                    log('Could not launch $emailLaunchUri');
                  }
                },
                child: Text(
                  'contact.mintinvoices@gmail.com',
                  style: TextStyles.medium(18.sp,
                      fontColor: AppColors.invoiceThemeBlue),
                ),
              ),
              Gap(40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget titleText(String title) {
    return Text(
      title,
      style: TextStyles.semiBold(
        20.sp,
        fontColor: AppColors.black,
      ),
    );
  }

  Widget descriptionText(String description) {
    return Text(
      description,
      style: TextStyles.medium(
        16.sp,
        fontColor: AppColors.black,
      ),
    );
  }
}
