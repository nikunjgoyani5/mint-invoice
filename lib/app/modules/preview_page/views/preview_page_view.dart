import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../exports.dart';
import '../controllers/preview_page_controller.dart';

class PreviewPageView extends GetView<PreviewPageController> {
  const PreviewPageView({super.key, this.invoiceUrl, this.docFile,});

  final String? invoiceUrl;
  final File? docFile;

  @override
  Widget build(BuildContext context) {

    return GetBuilder<PreviewPageController>(
        init:PreviewPageController() ,
        builder: (ctrl) {

      final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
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
              'Preview',
              style:
              TextStyles.semiBold(22.sp, fontColor: AppColors.blueShade2nd),
            ),
          ),
          // bottomNavigationBar: Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.h),
          //   child: CommonButton(
          //       onPressed: null,
          //       widget: Row(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           Text(
          //             'Save',
          //             style:
          //                 TextStyles.semiBold(20.sp, fontColor: AppColors.white),
          //           ),
          //           Gap(20.h),
          //           Assets.icons.nextArrow.svg()
          //         ],
          //       )),
          // ),
          body:


          controller.arg.isNotEmpty
              ? SfPdfViewer.network(
            controller.arg,
            key: pdfViewerKey,
          )
              :
          docFile != null ? SfPdfViewer.file(
            docFile!,
            key: pdfViewerKey,
          ) :

          invoiceUrl != null ? SfPdfViewer.network(
            invoiceUrl!,
            key: pdfViewerKey,
          ): const SizedBox());
    });
  }
}
