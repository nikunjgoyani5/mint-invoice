import 'package:url_launcher/url_launcher.dart';

import '../../../exports.dart';

class TermsOfUsePage extends StatelessWidget {
  const TermsOfUsePage({super.key});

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
          'Terms Of Use',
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
                'Terms and Conditions',
                style: TextStyles.bold(
                  24.sp,
                  fontColor: AppColors.black,
                ),
              ),
              Gap(10.h),
              Text(
                'Welcome to Mint Invoice! By using our mobile applications and services, you agree to comply with and be bound by the following terms and conditions. Please read them carefully. If you do not agree to these terms, please do not use our app.',
                style: TextStyles.medium(
                  16.sp,
                  fontColor: AppColors.black,
                ),
              ),
              Gap(20.h),
              titleText('1. Acceptance of Terms'),
              Gap(5.h),
              descriptionText(
                  'By accessing or using our applications under the publisher name Mint Invoice, you signify that you have read, understood, and agree to be bound by these Terms and Conditions. If you do not agree, you should discontinue using our services immediately.'),
              Gap(20.h),
              titleText('2. Eligibility'),
              Gap(5.h),
              descriptionText(
                  'By using our services, you affirm that you are either at least 18 years of age or possess legal parental or guardian consent and that you are fully able and competent to enter into the terms and conditions set forth in this agreement.'),
              Gap(20.h),
              titleText('3. License to Use the Application'),
              Gap(5.h),
              descriptionText(
                '''We grant you a limited, non-exclusive, non-transferable, and revocable license to use our mobile application and services strictly in accordance with these Terms and Conditions.
        
You may not:
    - Modify, copy, distribute, transmit, display, perform, reproduce, publish, license, create derivative works from, transfer, or sell any information, software, products, or services obtained from the app.
    - Reverse-engineer or decompile any part of the app.
    - Use the app in any unlawful manner or for any unlawful purpose.''',
              ),
              Gap(20.h),
              titleText('4. User Obligations'),
              Gap(5.h),
              descriptionText(
                '''As a user of Mint Invoice, you agree to:
- Provide accurate, current, and complete information as may be prompted by any registration forms within the app.
- Keep your login credentials confidential and promptly notify us if you suspect unauthorized use of your account.
- Use the app in compliance with applicable laws, including but not limited to privacy and intellectual property laws.''',
              ),
              Gap(20.h),
              titleText('5. Prohibited Conduct'),
              Gap(5.h),
              descriptionText(
                '''You agree not to:

- Engage in any activity that disrupts or interferes with our services.
- Upload any unlawful, harmful, or objectionable content.
- Attempt to access unauthorized areas of our services or servers.''',
              ),
              Gap(20.h),
              titleText('6. Privacy'),
              Gap(5.h),
              descriptionText(
                  'Your privacy is important to us. Our use of your information is governed by the Mint Invoice Privacy Policy, By using our app, you agree to the collection and use of information as outlined in the Privacy Policy.'),
              Gap(20.h),
              titleText('7. Third-Party Services'),
              Gap(5.h),
              descriptionText(
                  'Our app may contain links or grant access to third-party services. We do not control or endorse these third-party services and are not responsible for their availability or accuracy. Your interaction with third-party services is solely between you and the third party, and you should review their terms and conditions before engaging.'),
              Gap(20.h),
              titleText('8. Intellectual Property'),
              Gap(5.h),
              descriptionText(
                  'All content, features, and functionality of the app (including but not limited to information, text, graphics, logos, icons, images, and software) are the exclusive property of Mint Invoice or its licensors and are protected by copyright, trademark, and other intellectual property laws.'),
              Gap(20.h),
              titleText('9. Limitation of Liability'),
              Gap(5.h),
              descriptionText(
                  'To the maximum extent permitted by applicable law, Mint Invoice shall not be liable for any indirect, incidental, special, consequential, or punitive damages, including but not limited to loss of profits, data, or goodwill, arising out of or related to your use or inability to use the app, even if we have been advised of the possibility of such damages.'),
              Gap(20.h),
              titleText('10. Disclaimer of Warranties'),
              Gap(5.h),
              descriptionText(
                  'The app is provided on an "as-is" and "as-available" basis, without any warranties of any kind, either express or implied, including but not limited to implied warranties of merchantability, fitness for a particular purpose, or non-infringement. Mint Invoice does not guarantee the accuracy, completeness, or usefulness of any information on the app and does not warrant that the app will be error-free or uninterrupted.'),
              Gap(20.h),
              titleText('11. Termination'),
              Gap(5.h),
              descriptionText(
                  'We reserve the right to terminate or suspend your access to the app, without prior notice or liability, for any reason whatsoever, including, without limitation, breach of these Terms.'),
              Gap(20.h),
              titleText('12. Changes to the Terms'),
              Gap(5.h),
              descriptionText(
                  'We may revise and update these Terms from time to time. You are responsible for regularly reviewing these Terms. Continued use of the app following the posting of any changes to these Terms constitutes acceptance of those changes.'),
              Gap(20.h),
              titleText('13. Contact Us'),
              Gap(5.h),
              descriptionText(
                  'If you have any questions or concerns about these Terms and Conditions, please contact us at:'),
              Row(
                children: [
                  Text(
                    'Email: ',
                    style: TextStyles.medium(18.sp, fontColor: AppColors.black),
                  ),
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
                ],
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
