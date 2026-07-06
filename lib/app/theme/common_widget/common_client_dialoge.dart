// // ignore_for_file: prefer_single_quotes

// import '../../data/models/supplier_model.dart';
// import '../../modules/create_invoice_page/views/create_invoice_page_view.dart';
// import '../../modules/supplier_page/views/create_supplier_page.dart';
// import 'package:flutter/material.dart';

// import '../../../exports.dart';
// import '../../../main.dart';
// import '../../modules/create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
// import '../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';
// import '../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';
// import '../../modules/create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
// import '../../modules/create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
// import '../../modules/create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';

// class CommonClientDialoge extends StatefulWidget {
//   final String? page;
//   const CommonClientDialoge({super.key, this.page});

//   @override
//   State<CommonClientDialoge> createState() => _CommonClientDialogeState();
// }

// class _CommonClientDialogeState extends State<CommonClientDialoge> {
//   late CreateInvoicePageController createInvoicePageController;
//   late CreateEstimatePageController createEstimatePageController;
//   late CreateDeliveryNotePageController createDeliveryNotePageController;
//   late CreatePurchaseRecordPageController createPurchaseRecordPageController;
//   late CreatePurchaseReturnPageController createPurchaseReturnPageController;
//   late CreatePurchaseListPageController createPurchaseListPageController;

//   initializeController() {
//     if (widget.page == 'Invoice') {
//       createInvoicePageController = Get.find();
//     } else if (widget.page == 'Estimate') {
//       createEstimatePageController = Get.find();
//     } else if (widget.page == 'Delivery') {
//       createDeliveryNotePageController = Get.find();
//     } else if (widget.page == 'PurchaseOrder') {
//       createPurchaseRecordPageController = Get.find();
//     } else if (widget.page == 'PurchaseReturn') {
//       createPurchaseReturnPageController = Get.find();
//     } else if (widget.page == 'PurchaseList') {
//       createPurchaseListPageController = Get.find();
//     }
//   }

//   @override
//   void initState() {
//     initializeController();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 500.h,
//       width: Get.size.width,
//       margin: MediaQuery.of(context).viewInsets,
//       color: AppColors.white,
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Select Client',
//                   style: TextStyles.bold(22.sp),
//                 ),
//                 InkWell(
//                     onTap: () async {
//                       log('PAGE == ${widget.page}');
//                       if (widget.page == 'Invoice') {
//                         createInvoicePageController.emailController.clear();
//                         createInvoicePageController.phoneNumberController
//                             .clear();
//                         createInvoicePageController.streetAddressController
//                             .clear();
//                         createInvoicePageController.cityController.clear();
//                         createInvoicePageController.stateController.clear();
//                         createInvoicePageController.gstNumberController.clear();
//                         createInvoicePageController.postalCodeController
//                             .clear();
//                         createInvoicePageController.countryController.clear();
//                         await Navigator.of(context).push(
//                           MaterialPageRoute(
//                             builder: (context) => AddClientPageView(
//                               controller: createInvoicePageController,
//                             ),
//                           ),
//                         );
//                         // await Get.to(
//                         //     () => AddClientPageView(
//                         //         controller: createInvoicePageController),
//                         //     transition: Transition.cupertino);
//                         createInvoicePageController.update();
//                         setState(() {});
//                       } else if (widget.page == 'Estimate') {
//                         createEstimatePageController.emailController.clear();
//                         createEstimatePageController.phoneNumberController
//                             .clear();
//                         createEstimatePageController.streetAddressController
//                             .clear();
//                         createEstimatePageController.cityController.clear();
//                         createEstimatePageController.stateController.clear();
//                         createEstimatePageController.gstNumberController
//                             .clear();
//                         createEstimatePageController.postalCodeController
//                             .clear();
//                         createEstimatePageController.countryController.clear();
//                         await Navigator.of(context).push(
//                           MaterialPageRoute(
//                             builder: (context) => AddClientPageView(
//                               controller: createEstimatePageController,
//                             ),
//                           ),
//                         );
//                         // await Get.to(
//                         //     () => AddClientPageView(
//                         //         controller: createEstimatePageController),
//                         //     transition: Transition.cupertino);
//                         createEstimatePageController.update();
//                         setState(() {});
//                       } else if (widget.page == 'Delivery') {
//                         createDeliveryNotePageController.emailController
//                             .clear();
//                         createDeliveryNotePageController.phoneNumberController
//                             .clear();
//                         createDeliveryNotePageController.streetAddressController
//                             .clear();
//                         createDeliveryNotePageController.cityController.clear();
//                         createDeliveryNotePageController.stateController
//                             .clear();
//                         createDeliveryNotePageController.gstNumberController
//                             .clear();
//                         createDeliveryNotePageController.postalCodeController
//                             .clear();
//                         createDeliveryNotePageController.countryController
//                             .clear();
//                         await Navigator.of(context).push(
//                           MaterialPageRoute(
//                             builder: (context) => AddClientPageView(
//                               controller: createDeliveryNotePageController,
//                             ),
//                           ),
//                         );
//                         // await Get.to(
//                         //     () => AddClientPageView(
//                         //         controller: createDeliveryNotePageController),
//                         //     transition: Transition.cupertino);
//                         createDeliveryNotePageController.update();
//                         setState(() {});
//                       } else if (widget.page == 'PurchaseOrder') {
//                         await Get.to(() => CreateSupplierPageView(
//                             fromAdd: true,
//                             argData: SupplierData(
//                               name: createPurchaseRecordPageController
//                                   .supplierNameController.text,
//                             )));
//                         createPurchaseRecordPageController
//                             .supplierNameController
//                             .clear();
//                         createPurchaseRecordPageController.update();
//                         setState(() {});
//                       } else if (widget.page == 'PurchaseReturn') {
//                         await Get.to(() => CreateSupplierPageView(
//                             fromAdd: true,
//                             argData: SupplierData(
//                               name: createPurchaseReturnPageController
//                                   .supplierNameController.text,
//                             )));
//                         createPurchaseReturnPageController
//                             .supplierNameController
//                             .clear();
//                         createPurchaseReturnPageController.update();
//                         setState(() {});
//                       } else if (widget.page == 'PurchaseList') {
//                         await Get.to(() => CreateSupplierPageView(
//                             fromAdd: true,
//                             argData: SupplierData(
//                               name: createPurchaseListPageController
//                                   .supplierNameController.text,
//                             )));
//                         createPurchaseListPageController.supplierNameController
//                             .clear();
//                         createPurchaseListPageController.update();
//                         setState(() {});
//                       }
//                     },
//                     child: Assets.icons.add.svg()),
//               ],
//             ).paddingAll(20.w),
//             CommonTextField(
//               hintText: 'Search Client Name/Number',
//               maxLength: 35,
//               onChanged: (p0) {
//                 if (widget.page == 'Invoice') {
//                   createInvoicePageController.isclientSelected = false;
//                   createInvoicePageController.update();
//                   if (createInvoicePageController.selectedClientId != null) {
//                     createInvoicePageController.selectedClientId = null;
//                     createInvoicePageController.clientNameController.clear();
//                   }
//                 } else if (widget.page == 'Estimate') {
//                   createEstimatePageController.isclientSelected = false;
//                   createEstimatePageController.update();
//                   if (createEstimatePageController.selectedClientId != null) {
//                     createEstimatePageController.selectedClientId = null;
//                     createEstimatePageController.clientNameController.clear();
//                   }
//                 } else if (widget.page == 'Delivery') {
//                   createDeliveryNotePageController.isclientSelected = false;
//                   createDeliveryNotePageController.update();
//                   if (createDeliveryNotePageController.selectedClientId !=
//                       null) {
//                     createDeliveryNotePageController.selectedClientId = null;
//                     createDeliveryNotePageController.clientNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseOrder') {
//                   createPurchaseRecordPageController.issupplierSelected = false;
//                   createPurchaseRecordPageController.update();
//                   if (createPurchaseRecordPageController.selectedsupplierId !=
//                       null) {
//                     createPurchaseRecordPageController.selectedsupplierId =
//                         null;
//                     createPurchaseRecordPageController.supplierNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseReturn') {
//                   createPurchaseReturnPageController.isSupplierSelected = false;
//                   createPurchaseReturnPageController.update();
//                   if (createPurchaseReturnPageController.selectedSupplierId !=
//                       null) {
//                     createPurchaseReturnPageController.selectedSupplierId =
//                         null;
//                     createPurchaseReturnPageController.supplierNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseList') {
//                   createPurchaseListPageController.isSupplierSelected = false;
//                   createPurchaseListPageController.update();
//                   if (createPurchaseListPageController.selectedSupplierId !=
//                       null) {
//                     createPurchaseListPageController.selectedSupplierId = null;
//                     createPurchaseListPageController.supplierNameController
//                         .clear();
//                   }
//                 }
//                 setState(() {});
//               },
//               controller: (widget.page == "Invoice")
//                   ? createInvoicePageController.clientNameController
//                   : (widget.page == "Estimate")
//                       ? createEstimatePageController.clientNameController
//                       : (widget.page == "Delivery")
//                           ? createDeliveryNotePageController
//                               .clientNameController
//                           : (widget.page == "PurchaseOrder")
//                               ? createPurchaseRecordPageController
//                                   .supplierNameController
//                               : (widget.page == "PurchaseReturn")
//                                   ? createPurchaseReturnPageController
//                                       .supplierNameController
//                                   : (widget.page == "PurchaseList")
//                                       ? createPurchaseListPageController
//                                           .supplierNameController
//                                       : createInvoicePageController
//                                           .clientNameController,
//               prefixIcon: SizedBox(
//                 height: 18.sp,
//                 width: 18.sp,
//                 child: Center(
//                   child: Assets.icons.person.svg(),
//                 ),
//               ),
//             ).paddingSymmetric(horizontal: 15.w),
//             Gap(10.h),
//             SizedBox(
//               height: 250.h,
//               width: Get.size.width,
//               child: ListView.separated(
//                 padding: EdgeInsets.zero,
//                 shrinkWrap: true,
//                 separatorBuilder: (BuildContext context, int index) =>
//                     Gap(1.sp),
//                 itemCount: (widget.page == "Invoice")
//                     ? createInvoicePageController.filteredClients.length
//                     : (widget.page == "Estimate")
//                         ? createEstimatePageController.filteredClients.length
//                         : (widget.page == "Delivery")
//                             ? createDeliveryNotePageController
//                                 .filteredClients.length
//                             : (widget.page == "PurchaseOrder")
//                                 ? createPurchaseRecordPageController
//                                     .filteredSupplier.length
//                                 : (widget.page == "PurchaseReturn")
//                                     ? createPurchaseReturnPageController
//                                         .filteredSupplier.length
//                                     : (widget.page == "PurchaseList")
//                                         ? createPurchaseListPageController
//                                             .filteredSupplier.length
//                                         : 0,
//                 itemBuilder: (BuildContext context, int index) {
//                   return InkWell(
//                     onTap: () {
//                       if (widget.page == 'Invoice') {
//                         createInvoicePageController.selectedClientId =
//                             createInvoicePageController
//                                 .filteredClients[index].id;
//                         createInvoicePageController.clientNameController.text =
//                             createInvoicePageController
//                                     .filteredClients[index].name ??
//                                 '';
//                         createInvoicePageController.isclientSelected = true;
//                         appController.closeKeyboard();
//                       } else if (widget.page == 'Estimate') {
//                         createEstimatePageController.selectedClientId =
//                             createEstimatePageController
//                                 .filteredClients[index].id;
//                         createEstimatePageController.clientNameController.text =
//                             createEstimatePageController
//                                     .filteredClients[index].name ??
//                                 '';
//                         createEstimatePageController.isclientSelected = true;
//                         appController.closeKeyboard();
//                       } else if (widget.page == 'Delivery') {
//                         createDeliveryNotePageController.selectedClientId =
//                             createDeliveryNotePageController
//                                 .filteredClients[index].id;
//                         createDeliveryNotePageController.clientNameController
//                             .text = createDeliveryNotePageController
//                                 .filteredClients[index].name ??
//                             '';
//                         createDeliveryNotePageController.isclientSelected =
//                             true;
//                         appController.closeKeyboard();
//                       } else if (widget.page == 'PurchaseOrder') {
//                         createPurchaseRecordPageController.selectedsupplierId =
//                             createPurchaseRecordPageController
//                                 .filteredSupplier[index].id;
//                         createPurchaseRecordPageController
//                             .supplierNameController
//                             .text = createPurchaseRecordPageController
//                                 .filteredSupplier[index].name ??
//                             '';
//                         createPurchaseRecordPageController.issupplierSelected =
//                             true;
//                         appController.closeKeyboard();
//                         createPurchaseRecordPageController.update();
//                       } else if (widget.page == "PurchaseReturn") {
//                         createPurchaseReturnPageController.selectedSupplierId =
//                             createPurchaseReturnPageController
//                                 .filteredSupplier[index].id;
//                         createPurchaseReturnPageController
//                             .supplierNameController
//                             .text = createPurchaseReturnPageController
//                                 .filteredSupplier[index].name ??
//                             '';
//                         createPurchaseReturnPageController.isSupplierSelected =
//                             true;
//                         appController.closeKeyboard();
//                         createPurchaseReturnPageController.update();
//                       } else if (widget.page == 'PurchaseList') {
//                         createPurchaseListPageController.selectedSupplierId =
//                             createPurchaseListPageController
//                                 .filteredSupplier[index].id;
//                         createPurchaseListPageController.supplierNameController
//                             .text = createPurchaseListPageController
//                                 .filteredSupplier[index].name ??
//                             '';
//                         createPurchaseListPageController.isSupplierSelected =
//                             true;
//                         appController.closeKeyboard();
//                         createPurchaseListPageController.update();
//                       }
//                       Get.back();
//                     },
//                     child: Container(
//                       // margin: EdgeInsets.all(2.sp),
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 15, vertical: 5),
//                       decoration: BoxDecoration(
//                           color: AppColors.white,
//                           border: Border(
//                               bottom: BorderSide(
//                                   width: 2,
//                                   color: AppColors.grey929da9.withOpacity(0.2)))
//                           //      boxShadow: [
//                           //   BoxShadow(
//                           //     color: AppColors.f9f9f9,
//                           //     spreadRadius: 2,
//                           //     blurRadius: 2,
//                           //   )
//                           // ]
//                           ),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: ListTile(
//                           minTileHeight: 40,
//                           minVerticalPadding: 0.0,
//                           contentPadding: EdgeInsets.zero,
//                           leading: CircleAvatar(
//                             radius: 20.r,
//                             backgroundColor: getRandomColor(),
//                             child: Text(
//                               (widget.page == "Invoice")
//                                   ? appController.getFirstLetter(
//                                       createInvoicePageController
//                                           .filteredClients[index].name!,
//                                     )
//                                   : (widget.page == "Estimate")
//                                       ? appController.getFirstLetter(
//                                           createEstimatePageController
//                                               .filteredClients[index].name!,
//                                         )
//                                       : (widget.page == "Delivery")
//                                           ? appController.getFirstLetter(
//                                               createDeliveryNotePageController
//                                                   .filteredClients[index].name!,
//                                             )
//                                           : (widget.page == "PurchaseOrder")
//                                               ? appController.getFirstLetter(
//                                                   createPurchaseRecordPageController
//                                                       .filteredSupplier[index]
//                                                       .name!,
//                                                 )
//                                               : (widget.page ==
//                                                       "PurchaseReturn")
//                                                   ? appController
//                                                       .getFirstLetter(
//                                                       createPurchaseReturnPageController
//                                                           .filteredSupplier[
//                                                               index]
//                                                           .name!,
//                                                     )
//                                                   : (widget.page ==
//                                                           "PurchaseList")
//                                                       ? appController
//                                                           .getFirstLetter(
//                                                           createPurchaseListPageController
//                                                               .filteredSupplier[
//                                                                   index]
//                                                               .name!,
//                                                         )
//                                                       : '',
//                               style: TextStyles.semiBold(
//                                 16.sp,
//                                 fontColor: AppColors.white,
//                               ),
//                             ),
//                             // child: Assets.icons.person
//                             //     .svg(height: 20, width: 20),
//                           ),
//                           title: Text(
//                             (widget.page == "Invoice")
//                                 ? createInvoicePageController
//                                         .filteredClients[index].name ??
//                                     ''
//                                 : (widget.page == "Estimate")
//                                     ? createEstimatePageController
//                                             .filteredClients[index].name ??
//                                         ''
//                                     : (widget.page == "Delivery")
//                                         ? createDeliveryNotePageController
//                                                 .filteredClients[index].name ??
//                                             ''
//                                         : (widget.page == "PurchaseOrder")
//                                             ? createPurchaseRecordPageController
//                                                     .filteredSupplier[index]
//                                                     .name ??
//                                                 ''
//                                             : (widget.page == "PurchaseReturn")
//                                                 ? createPurchaseReturnPageController
//                                                         .filteredSupplier[index]
//                                                         .name ??
//                                                     ''
//                                                 : (widget.page ==
//                                                         "PurchaseList")
//                                                     ? createPurchaseListPageController
//                                                             .filteredSupplier[
//                                                                 index]
//                                                             .name ??
//                                                         ''
//                                                     : '',
//                             style: TextStyles.semiBold(
//                               18.sp,
//                               fontColor: AppColors.black,
//                             ),
//                           ),
//                           subtitle: (widget.page == "Invoice" &&
//                                   createInvoicePageController
//                                           .filteredClients[index]
//                                           .mobileNumber !=
//                                       null)
//                               ? Text(
//                                   createInvoicePageController
//                                           .filteredClients[index]
//                                           .mobileNumber ??
//                                       '',
//                                   style: TextStyles.medium(
//                                     14.sp,
//                                     fontColor: AppColors.grey616161,
//                                   ),
//                                 )
//                               : (widget.page == "Estimate" &&
//                                       createEstimatePageController
//                                               .filteredClients[index]
//                                               .mobileNumber !=
//                                           null)
//                                   ? Text(
//                                       createEstimatePageController
//                                               .filteredClients[index]
//                                               .mobileNumber ??
//                                           '',
//                                       style: TextStyles.medium(
//                                         14.sp,
//                                         fontColor: AppColors.grey616161,
//                                       ),
//                                     )
//                                   : (widget.page == "Delivery" &&
//                                           createDeliveryNotePageController
//                                                   .filteredClients[index]
//                                                   .mobileNumber !=
//                                               null)
//                                       ? Text(
//                                           createDeliveryNotePageController
//                                                   .filteredClients[index]
//                                                   .mobileNumber ??
//                                               '',
//                                           style: TextStyles.medium(
//                                             14.sp,
//                                             fontColor: AppColors.grey616161,
//                                           ),
//                                         )
//                                       : (widget.page == "PurchaseOrder" &&
//                                               createPurchaseRecordPageController
//                                                       .filteredSupplier[index]
//                                                       .mobileNumber !=
//                                                   null)
//                                           ? Text(
//                                               createPurchaseRecordPageController
//                                                       .filteredSupplier[index]
//                                                       .mobileNumber ??
//                                                   '',
//                                               style: TextStyles.medium(
//                                                 14.sp,
//                                                 fontColor: AppColors.grey616161,
//                                               ),
//                                             )
//                                           : (widget.page == "PurchaseReturn" &&
//                                                   createPurchaseReturnPageController
//                                                           .filteredSupplier[
//                                                               index]
//                                                           .mobileNumber !=
//                                                       null)
//                                               ? Text(
//                                                   createPurchaseReturnPageController
//                                                           .filteredSupplier[
//                                                               index]
//                                                           .mobileNumber ??
//                                                       '',
//                                                   style: TextStyles.medium(
//                                                     14.sp,
//                                                     fontColor:
//                                                         AppColors.grey616161,
//                                                   ),
//                                                 )
//                                               : (widget.page ==
//                                                           "PurchaseList" &&
//                                                       createPurchaseListPageController
//                                                               .filteredSupplier[index]
//                                                               .mobileNumber !=
//                                                           null)
//                                                   ? Text(
//                                                       createPurchaseListPageController
//                                                               .filteredSupplier[
//                                                                   index]
//                                                               .mobileNumber ??
//                                                           '',
//                                                       style: TextStyles.medium(
//                                                         14.sp,
//                                                         fontColor: AppColors
//                                                             .grey616161,
//                                                       ),
//                                                     )
//                                                   : null,
//                           // trailing: (controller.filteredClients[index]
//                           //             .isPhoneBook ??
//                           //         false)
//                           //     ? const Icon(Icons.phone)
//                           //     : null,
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//             CommonButton(
//                 onPressed: () {
//                   if (widget.page == 'Invoice') {
//                     if (createInvoicePageController.selectedClientId == null) {
//                       createInvoicePageController.clientNameController.clear();
//                     }
//                   } else if (widget.page == 'Estimate') {
//                     if (createEstimatePageController.selectedClientId == null) {
//                       createEstimatePageController.clientNameController.clear();
//                     }
//                   } else if (widget.page == 'Delivery') {
//                     if (createDeliveryNotePageController.selectedClientId ==
//                         null) {
//                       createDeliveryNotePageController.clientNameController
//                           .clear();
//                     }
//                   } else if (widget.page == 'PurchaseOrder') {
//                     if (createPurchaseRecordPageController.selectedsupplierId ==
//                         null) {
//                       createPurchaseRecordPageController.supplierNameController
//                           .clear();
//                     }
//                   } else if (widget.page == 'PurchaseReturn') {
//                     if (createPurchaseReturnPageController.selectedSupplierId ==
//                         null) {
//                       createPurchaseReturnPageController.supplierNameController
//                           .clear();
//                     }
//                   } else if (widget.page == 'PurchaseList') {
//                     if (createPurchaseListPageController.selectedSupplierId ==
//                         null) {
//                       createPurchaseListPageController.supplierNameController
//                           .clear();
//                     }
//                   }
//                   Get.back();
//                 },
//                 widget: Text(
//                   'Close',
//                   style: TextStyles.semiBold(18.sp, fontColor: AppColors.white),
//                 )).paddingAll(20.sp),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: prefer_single_quotes

/// == == == ORIGINAL == == == == ==
library;

// import '../../data/repositories/clients_repository.dart';
//
// import '../../data/models/all_clients_of_business_response_model.dart';
// import '../../data/models/supplier_model.dart';
// import '../../modules/create_invoice_page/views/add_client_page_view.dart';
// import '../../modules/supplier_page/views/create_supplier_page.dart';
// import '../../../exports.dart';
// import '../../../main.dart';
// import '../../modules/create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
// import '../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';
// import '../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';
// import '../../modules/create_purchase_list_page/controllers/create_purchase_list_page_controller.dart';
// import '../../modules/create_purchase_record_page/controllers/create_purchase_record_page_controller.dart';
// import '../../modules/create_purchase_return_page/controllers/create_purchase_return_page_controller.dart';
//
// class CommonClientDialoge extends StatefulWidget {
//   final String? page;
//
//   const CommonClientDialoge({super.key, this.page});
//
//   @override
//   State<CommonClientDialoge> createState() => _CommonClientDialogeState();
// }
//
// class _CommonClientDialogeState extends State<CommonClientDialoge> {
//   TextEditingController clientNameController = TextEditingController();
//   late CreateInvoicePageController createInvoicePageController;
//   late CreateEstimatePageController createEstimatePageController;
//   late CreateDeliveryNotePageController createDeliveryNotePageController;
//   late CreatePurchaseRecordPageController createPurchaseRecordPageController;
//   late CreatePurchaseReturnPageController createPurchaseReturnPageController;
//   late CreatePurchaseListPageController createPurchaseListPageController;
//
//   initializeController() {
//     if (widget.page == 'Invoice') {
//       createInvoicePageController = Get.find();
//     } else if (widget.page == 'Estimate') {
//       createEstimatePageController = Get.find();
//     } else if (widget.page == 'Delivery') {
//       createDeliveryNotePageController = Get.find();
//     } else if (widget.page == 'PurchaseOrder') {
//       createPurchaseRecordPageController = Get.find();
//     } else if (widget.page == 'PurchaseReturn') {
//       createPurchaseReturnPageController = Get.find();
//     } else if (widget.page == 'PurchaseList') {
//       createPurchaseListPageController = Get.find();
//     }
//   }
//
//   searchClient(String searchText) {
//     try {
//       List<BusinessClient> results = [];
//       if (searchText.isEmpty) {
//         results = clientsData;
//       } else {
//         results = clientsData
//             .where((ele) =>
//                 ele.name!.toLowerCase().contains(searchText.toLowerCase()))
//             .toList();
//       }
//       searchedClient = results;
//       setState(() {});
//     } catch (e) {
//       log('SEARCH CLIENT :: ERROR => $e');
//     }
//   }
//
//   StreamController<AllClientsOfBusinessDTO> streamController =
//       StreamController<AllClientsOfBusinessDTO>();
//
//   Stream<AllClientsOfBusinessDTO> get clientDataStream =>
//       streamController.stream;
//
//   final _clientsData = <BusinessClient>[].obs;
//
//   List<BusinessClient> get clientsData => _clientsData.value;
//
//   set clientsData(List<BusinessClient> value) => _clientsData.value = value;
//
//   final _searchedClient = <BusinessClient>[].obs;
//
//   List<BusinessClient> get searchedClient => _searchedClient.value;
//
//   set searchedClient(List<BusinessClient> value) =>
//       _searchedClient.value = value;
//
//   getAllClients() async {
//     try {
//       AllClientsOfBusinessDTO res =
//           await ClientsRepository.getAllClientsOfBusiness(
//         id: StorageService.getBusinessId(),
//       );
//       clientsData = res.data!;
//       searchedClient = clientsData;
//       searchedClient = clientsData;
//       streamController.sink.add(res);
//       setState(() {});
//     } on DioException catch (e) {
//       log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
//     } catch (e) {
//       log('GET ALL CLIENTS :: ERROR => $e');
//     }
//   }
//
//   @override
//   void initState() {
//     initializeController();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 550.h,
//       width: Get.size.width,
//       margin: MediaQuery.of(context).viewInsets,
//       color: AppColors.white,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Select Client',
//                 style: TextStyles.bold(22.sp),
//               ),
//               InkWell(
//                   onTap: () async {
//                     log('PAGE == ${widget.page}');
//                     if (widget.page == 'Invoice') {
//                       createInvoicePageController.emailController.clear();
//                       createInvoicePageController.phoneNumberController.clear();
//                       createInvoicePageController.streetAddressController
//                           .clear();
//                       createInvoicePageController.cityController.clear();
//                       createInvoicePageController.stateController.clear();
//                       createInvoicePageController.gstNumberController.clear();
//                       createInvoicePageController.postalCodeController.clear();
//                       createInvoicePageController.countryController.clear();
//                       await Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => AddClientPageView(
//                             controller: createInvoicePageController,
//                           ),
//                         ),
//                       );
//                       // await Get.to(
//                       //     () => AddClientPageView(
//                       //         controller: createInvoicePageController),
//                       //     transition: Transition.cupertino);
//                       createInvoicePageController.update();
//                       setState(() {});
//                     } else if (widget.page == 'Estimate') {
//                       createEstimatePageController.emailController.clear();
//                       createEstimatePageController.phoneNumberController
//                           .clear();
//                       createEstimatePageController.streetAddressController
//                           .clear();
//                       createEstimatePageController.cityController.clear();
//                       createEstimatePageController.stateController.clear();
//                       createEstimatePageController.gstNumberController.clear();
//                       createEstimatePageController.postalCodeController.clear();
//                       createEstimatePageController.countryController.clear();
//                       await Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => AddClientPageView(
//                             controller: createEstimatePageController,
//                           ),
//                         ),
//                       );
//                       // await Get.to(
//                       //     () => AddClientPageView(
//                       //         controller: createEstimatePageController),
//                       //     transition: Transition.cupertino);
//                       createEstimatePageController.update();
//                       setState(() {});
//                     } else if (widget.page == 'Delivery') {
//                       createDeliveryNotePageController.emailController.clear();
//                       createDeliveryNotePageController.phoneNumberController
//                           .clear();
//                       createDeliveryNotePageController.streetAddressController
//                           .clear();
//                       createDeliveryNotePageController.cityController.clear();
//                       createDeliveryNotePageController.stateController.clear();
//                       createDeliveryNotePageController.gstNumberController
//                           .clear();
//                       createDeliveryNotePageController.postalCodeController
//                           .clear();
//                       createDeliveryNotePageController.countryController
//                           .clear();
//                       await Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => AddClientPageView(
//                             controller: createDeliveryNotePageController,
//                           ),
//                         ),
//                       );
//                       // await Get.to(
//                       //     () => AddClientPageView(
//                       //         controller: createDeliveryNotePageController),
//                       //     transition: Transition.cupertino);
//                       createDeliveryNotePageController.update();
//                       setState(() {});
//                     } else if (widget.page == 'PurchaseOrder') {
//                       await Get.to(() => CreateSupplierPageView(
//                           fromAdd: true,
//                           argData: SupplierData(
//                             name: createPurchaseRecordPageController
//                                 .supplierNameController.text,
//                           )));
//                       createPurchaseRecordPageController.supplierNameController
//                           .clear();
//                       createPurchaseRecordPageController.update();
//                       setState(() {});
//                     } else if (widget.page == 'PurchaseReturn') {
//                       await Get.to(() => CreateSupplierPageView(
//                           fromAdd: true,
//                           argData: SupplierData(
//                             name: createPurchaseReturnPageController
//                                 .supplierNameController.text,
//                           )));
//                       createPurchaseReturnPageController.supplierNameController
//                           .clear();
//                       createPurchaseReturnPageController.update();
//                       setState(() {});
//                     } else if (widget.page == 'PurchaseList') {
//                       await Get.to(() => CreateSupplierPageView(
//                           fromAdd: true,
//                           argData: SupplierData(
//                             name: createPurchaseListPageController
//                                 .supplierNameController.text,
//                           )));
//                       createPurchaseListPageController.supplierNameController
//                           .clear();
//                       createPurchaseListPageController.update();
//                       setState(() {});
//                     }
//                     await getAllClients();
//                   },
//                   child: Assets.icons.add.svg()),
//             ],
//           ).paddingAll(20.w),
//           CommonTextField(
//             hintText: 'Search Client',maxLines: 1,
//             maxLength: 35,
//             controller: clientNameController,
//             onChanged: (p0) {
//               searchClient(p0);
//             },
//             prefixIcon: SizedBox(
//               height: 18.sp,
//               width: 18.sp,
//               child: Center(
//                 child: Assets.icons.person.svg(),
//               ),
//             ),
//           ).paddingSymmetric(horizontal: 15.w),
//           Gap(10.h),
//           StreamBuilder<AllClientsOfBusinessDTO>(
//               stream: clientDataStream,
//               builder: (context, snapshot) {
//                 if (snapshot.hasError) {
//                   return const Text('Error fetching data');
//                 } else if (snapshot.hasData) {
//                   return SizedBox(
//                     height: 280.h,
//                     width: Get.size.width,
//                     child: ListView.separated(
//                       padding: EdgeInsets.zero,
//                       shrinkWrap: true,
//                       separatorBuilder: (BuildContext context, int index) =>
//                           Gap(1.sp),
//                       itemCount: searchedClient.length,
//                       itemBuilder: (BuildContext context, int index) {
//                         return InkWell(
//                           onTap: () {
//                             if (widget.page == 'Invoice') {
//                               createInvoicePageController.selectedClientId =
//                                   searchedClient[index].id;
//                               createInvoicePageController.clientNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createInvoicePageController.isclientSelected =
//                                   true;
//                               appController.closeKeyboard();
//                             } else if (widget.page == 'Estimate') {
//                               createEstimatePageController.selectedClientId =
//                                   searchedClient[index].id;
//                               createEstimatePageController.clientNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createEstimatePageController.isclientSelected =
//                                   true;
//                               appController.closeKeyboard();
//                             } else if (widget.page == 'Delivery') {
//                               createDeliveryNotePageController
//                                   .selectedClientId = searchedClient[index].id;
//                               createDeliveryNotePageController
//                                   .clientNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createDeliveryNotePageController
//                                   .isclientSelected = true;
//                               appController.closeKeyboard();
//                             } else if (widget.page == 'PurchaseOrder') {
//                               createPurchaseRecordPageController
//                                       .selectedsupplierId =
//                                   searchedClient[index].id;
//                               createPurchaseRecordPageController
//                                   .supplierNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createPurchaseRecordPageController
//                                   .issupplierSelected = true;
//                               appController.closeKeyboard();
//                               createPurchaseRecordPageController.update();
//                             } else if (widget.page == "PurchaseReturn") {
//                               createPurchaseReturnPageController
//                                       .selectedSupplierId =
//                                   searchedClient[index].id;
//                               createPurchaseReturnPageController
//                                   .supplierNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createPurchaseReturnPageController
//                                   .isSupplierSelected = true;
//                               appController.closeKeyboard();
//                               createPurchaseReturnPageController.update();
//                             } else if (widget.page == 'PurchaseList') {
//                               createPurchaseListPageController
//                                       .selectedSupplierId =
//                                   searchedClient[index].id;
//                               createPurchaseListPageController
//                                   .supplierNameController
//                                   .text = searchedClient[index].name ?? '';
//                               createPurchaseListPageController
//                                   .isSupplierSelected = true;
//                               appController.closeKeyboard();
//                               createPurchaseListPageController.update();
//                             }
//                             Get.back();
//                           },
//                           child: Container(
//                             // margin: EdgeInsets.all(2.sp),
//                             width: double.infinity,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 15, vertical: 5),
//                             decoration: BoxDecoration(
//                                 color: AppColors.white,
//                                 border: Border(
//                                     bottom: BorderSide(
//                                         width: 2,
//                                         color: AppColors.grey929da9
//                                             .withOpacity(0.2)))
//                                 //      boxShadow: [
//                                 //   BoxShadow(
//                                 //     color: AppColors.f9f9f9,
//                                 //     spreadRadius: 2,
//                                 //     blurRadius: 2,
//                                 //   )
//                                 // ]
//                                 ),
//                             child: Align(
//                               alignment: Alignment.centerLeft,
//                               child: ListTile(
//                                 minTileHeight: 40,
//                                 minVerticalPadding: 0.0,
//                                 contentPadding: EdgeInsets.zero,
//                                 leading: CircleAvatar(
//                                   radius: 20.r,
//                                   backgroundColor: getRandomColor(),
//                                   child: Text(
//                                     appController.getFirstLetter(
//                                       searchedClient[index].name ?? '',
//                                     ),
//                                     style: TextStyles.semiBold(
//                                       16.sp,
//                                       fontColor: AppColors.white,
//                                     ),
//                                   ),
//                                   // child: Assets.icons.person
//                                   //     .svg(height: 20, width: 20),
//                                 ),
//                                 title: Text(
//                                   searchedClient[index].name ?? '',
//                                   style: TextStyles.semiBold(
//                                     18.sp,
//                                     fontColor: AppColors.black,
//                                   ),
//                                 ),
//                                 subtitle: Text(
//                                   searchedClient[index].mobileNumber ?? '',
//                                   style: TextStyles.semiBold(
//                                     18.sp,
//                                     fontColor: AppColors.black,
//                                   ),
//                                 ),
//                                 // trailing: (controller.filteredClients[index]
//                                 //             .isPhoneBook ??
//                                 //         false)
//                                 //     ? const Icon(Icons.phone)
//                                 //     : null,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 } else {
//                   getAllClients();
//                   return SizedBox(
//                     height: 250.h,
//                     child: const Center(
//                       child: CircularProgressIndicator(),
//                     ),
//                   );
//                 }
//               }),
//           CommonButton(
//               onPressed: () {
//                 if (widget.page == 'Invoice') {
//                   if (createInvoicePageController.selectedClientId == null) {
//                     createInvoicePageController.clientNameController.clear();
//                   }
//                 } else if (widget.page == 'Estimate') {
//                   if (createEstimatePageController.selectedClientId == null) {
//                     createEstimatePageController.clientNameController.clear();
//                   }
//                 } else if (widget.page == 'Delivery') {
//                   if (createDeliveryNotePageController.selectedClientId ==
//                       null) {
//                     createDeliveryNotePageController.clientNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseOrder') {
//                   if (createPurchaseRecordPageController.selectedsupplierId ==
//                       null) {
//                     createPurchaseRecordPageController.supplierNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseReturn') {
//                   if (createPurchaseReturnPageController.selectedSupplierId ==
//                       null) {
//                     createPurchaseReturnPageController.supplierNameController
//                         .clear();
//                   }
//                 } else if (widget.page == 'PurchaseList') {
//                   if (createPurchaseListPageController.selectedSupplierId ==
//                       null) {
//                     createPurchaseListPageController.supplierNameController
//                         .clear();
//                   }
//                 }
//                 Get.back();
//               },
//               widget: Text(
//                 'Close',
//                 style: TextStyles.semiBold(18.sp, fontColor: AppColors.white),
//               )).paddingAll(20.sp),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/cupertino.dart';

/// == == == NEEL * NEW DESIGN FOR CLIENT SELECTION AS FIGMA == == ==
/// == == == == == BOTTOM SHEET == == == == ==

import '../../../exports.dart';
import '../../../main.dart';
import '../../data/models/all_clients_of_business_response_model.dart';
import '../../data/repositories/clients_repository.dart';
import '../../modules/client_report_page/controllers/client_report_page_controller.dart';
import '../../modules/create_delivery_note_page/controllers/create_delivery_note_page_controller.dart';
import '../../modules/create_estimate_page/controllers/create_estimate_page_controller.dart';
import '../../modules/create_invoice_page/controllers/create_invoice_page_controller.dart';
import '../../modules/create_invoice_page/views/add_client_page_view.dart';
import '../../modules/items_report_page/controllers/items_report_page_controller.dart';
import '../../modules/payment_report_page/controllers/payment_report_page_controller.dart';
import 'custom_check_box/custom_checkbox.dart';

class CommonClientSelectionSheet extends StatefulWidget {
  final String? page;

  const CommonClientSelectionSheet({super.key, this.page});

  @override
  State<CommonClientSelectionSheet> createState() =>
      _CommonClientSelectionSheetState();
}

class _CommonClientSelectionSheetState
    extends State<CommonClientSelectionSheet> {
  TextEditingController clientNameController = TextEditingController();
  late CreateInvoicePageController createInvoicePageController;
  late CreateEstimatePageController createEstimatePageController;
  late CreateDeliveryNotePageController createDeliveryNotePageController;
  late PaymentReportPageController paymentReportPageController;
  late ClientReportPageController clientReportPageController;
  late ItemsReportPageController itemReportPageController;

  initializeController() {
    if (widget.page == 'Invoice') {
      createInvoicePageController = Get.find();
    } else if (widget.page == 'Estimate') {
      createEstimatePageController = Get.find();
    } else if (widget.page == 'Delivery') {
      createDeliveryNotePageController = Get.find();
    } else if (widget.page == 'PaymentReport') {
      paymentReportPageController = Get.find();
    } else if (widget.page == 'ClientReport') {
      clientReportPageController = Get.find();
    } else if (widget.page == 'ItemReport') {
      itemReportPageController = Get.find();
    }
  }

  searchClient(String searchText) {
    try {
      List<BusinessClient> results = [];
      if (searchText.isEmpty) {
        results = clientsData;
      } else {
        results = clientsData
            .where((ele) =>
                (ele.name!.toLowerCase().contains(searchText.toLowerCase()) ||
                    (ele.mobileNumber ?? '')
                        .toLowerCase()
                        .contains(searchText.toLowerCase())))
            .toList();
      }
      searchedClient = results;
      setState(() {});
    } catch (e) {
      log('SEARCH CLIENT :: ERROR => $e');
    }
  }

  StreamController<AllClientsOfBusinessDTO> streamController =
      StreamController<AllClientsOfBusinessDTO>();

  Stream<AllClientsOfBusinessDTO> get clientDataStream =>
      streamController.stream;

  final _clientsData = <BusinessClient>[].obs;

  List<BusinessClient> get clientsData => _clientsData.value;

  set clientsData(List<BusinessClient> value) => _clientsData.value = value;

  final _searchedClient = <BusinessClient>[].obs;

  List<BusinessClient> get searchedClient => _searchedClient.value;

  set searchedClient(List<BusinessClient> value) =>
      _searchedClient.value = value;

  getAllClients() async {
    try {
      AllClientsOfBusinessDTO? res =
          await ClientsRepository.getAllClientsOfBusiness(
        id: StorageService.getBusinessId(),
      );
      clientsData = res!.data!;
      searchedClient = clientsData;
      searchedClient = clientsData;
      streamController.sink.add(res);
      setState(() {});
    } on DioException catch (e) {
      log('GET ALL CLIENTS :: DIO EXCEPTION => $e');
    } catch (e) {
      log('GET ALL CLIENTS :: ERROR => $e');
    }
  }

  @override
  void initState() {
    initializeController();
    super.initState();
  }

  bool isClientSelected(BusinessClient? data) {
    if (data != null) {
      String id = data.id ?? '';
      switch (widget.page) {
        case 'Invoice':
          return id == createInvoicePageController.selectedClientId;
        case 'Estimate':
          return id == createEstimatePageController.selectedClientId;
        case 'Delivery':
          return id == createDeliveryNotePageController.selectedClientId;
        case 'PaymentReport':
          return id == paymentReportPageController.selectedClientId;
        case 'ClientReport':
          return clientReportPageController.selectedClient
              .any((client) => client.id == id);
        default:
          return id == itemReportPageController.selectedClientId;
      }
    } else {
      return false;
    }
  }

  selectClient(BusinessClient? data) {
    if (data != null) {
      String id = data.id ?? '';
      String name = data.name ?? '';
      switch (widget.page) {
        case 'Invoice':
          createInvoicePageController.selectedClientId = id;
          createInvoicePageController.clientNameController.text = name;
          createInvoicePageController.isclientSelected = true;
          break;
        case 'Estimate':
          createEstimatePageController.selectedClientId = id;
          createEstimatePageController.clientNameController.text = name;
          createEstimatePageController.isclientSelected = true;
          break;
        case 'Delivery':
          createDeliveryNotePageController.selectedClientId = id;
          createDeliveryNotePageController.clientNameController.text = name;
          createDeliveryNotePageController.isclientSelected = true;
          break;
        case 'PaymentReport':
          paymentReportPageController.selectedClientId = id;
          paymentReportPageController.clientNameController.text = name;
          paymentReportPageController.isclientSelected = true;
          break;
        case 'ClientReport':
          bool isAvailable = clientReportPageController.selectedClient
              .any((client) => client.id == id);
          isAvailable
              ? clientReportPageController.selectedClient
                  .removeWhere((client) => client.id == id)
              : clientReportPageController.selectedClient.add(data);
          clientReportPageController.update();
          break;
        case 'ItemReport':
          itemReportPageController.selectedClientId = id;
          itemReportPageController.clientNameController.text = name;
          itemReportPageController.isclientSelected = true;
          break;
      }
      appController.closeKeyboard();
      if (widget.page != 'ClientReport') {
        Get.back();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: appController.closeKeyboard,
      child: Container(
        height: MediaQuery.of(context).size.height - 70.h,
        width: Get.size.width,
        decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15))),
        margin: EdgeInsets.only(top: 100.h),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text('Cancel'),
                    ),
                    (widget.page == 'Invoice' ||
                            widget.page == 'Estimate' ||
                            widget.page == 'Delivery')
                        ? CupertinoButton(
                            onPressed: () {
                              if (widget.page == 'Invoice') {
                                createInvoicePageController.clientNameController
                                    .clear();
                                createInvoicePageController.emailController
                                    .clear();
                                createInvoicePageController
                                    .phoneNumberController
                                    .clear();
                                createInvoicePageController
                                    .streetAddressController
                                    .clear();
                                createInvoicePageController.cityController
                                    .clear();
                                createInvoicePageController.stateController
                                    .clear();
                                createInvoicePageController.gstNumberController
                                    .clear();
                                createInvoicePageController.postalCodeController
                                    .clear();
                                createInvoicePageController.countryController
                                    .clear();
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddClientPageView(
                                      // controller: createInvoicePageController,
                                      page: widget.page!,
                                    ),
                                  ),
                                );
                              } else if (widget.page == 'Estimate') {
                                createEstimatePageController
                                    .clientNameController
                                    .clear();
                                createEstimatePageController.emailController
                                    .clear();
                                createEstimatePageController
                                    .phoneNumberController
                                    .clear();
                                createEstimatePageController
                                    .streetAddressController
                                    .clear();
                                createEstimatePageController.cityController
                                    .clear();
                                createEstimatePageController.stateController
                                    .clear();
                                createEstimatePageController.gstNumberController
                                    .clear();
                                createEstimatePageController
                                    .postalCodeController
                                    .clear();
                                createEstimatePageController.countryController
                                    .clear();
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddClientPageView(
                                      // controller: createEstimatePageController,
                                      page: widget.page!,
                                    ),
                                  ),
                                );
                              } else if (widget.page == 'Delivery') {
                                createDeliveryNotePageController
                                    .clientNameController
                                    .clear();
                                createDeliveryNotePageController.emailController
                                    .clear();
                                createDeliveryNotePageController
                                    .phoneNumberController
                                    .clear();
                                createDeliveryNotePageController
                                    .streetAddressController
                                    .clear();
                                createDeliveryNotePageController.cityController
                                    .clear();
                                createDeliveryNotePageController.stateController
                                    .clear();
                                createDeliveryNotePageController
                                    .gstNumberController
                                    .clear();
                                createDeliveryNotePageController
                                    .postalCodeController
                                    .clear();
                                createDeliveryNotePageController
                                    .countryController
                                    .clear();
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddClientPageView(
                                      // controller: createDeliveryNotePageController,
                                      page: widget.page!,
                                    ),
                                  ),
                                );
                              }
                            },
                            child: Row(
                              children: [
                                Icon(
                                  Icons.add,
                                  color: AppColors().dynamicThemeColor,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'Add Client',
                                  style: TextStyles.medium(
                                    20.sp,
                                    fontColor: AppColors().dynamicThemeColor,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
                Text(
                  'Clients',
                  style: TextStyles.semiBold(25.sp, fontColor: AppColors.black),
                ).paddingOnly(left: 15),
                CommonTextFieldIos(
                  hintText: 'Search client',
                  controller: clientNameController,
                  maxLines: 1,
                  prefixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.search_rounded,
                      color: AppColors.grey929da9,
                      size: 25.sp,
                    ),
                  ),
                  /* suffixIcon: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Assets.icons.close.svg(height: 20.h, width: 20.w),
                  ),*/
                  onChanged: (p0) async {
                    searchClient(p0);
                  },
                  fillColor: AppColors.grayDividerColor,
                ).paddingAll(10),
                /* CommonTextField(
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColors.grey929da9,
                    size: 25.sp,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Assets.icons.close.svg(height: 20.h, width: 20.w),
                  ),
                  onChanged: (p0) async {
                    searchClient(p0);
                  },
                  fillColor: AppColors.white,
                  hintText: 'Search Client',
                  controller: clientNameController,
                ),*/
                /*         (widget.page == 'Invoice' ||
                        widget.page == 'Estimate' ||
                        widget.page == 'Delivery')
                    ? Container(
                        height: 60.h,
                        width: Get.size.width,
                        decoration: const BoxDecoration(
                          color: AppColors.f9f9f9,
                          border: Border(
                            top: BorderSide(
                              color: AppColors.f1f1f1,
                            ),
                          ),
                        ),
                        child: TextButton(
                          onPressed: () {
                            if (widget.page == 'Invoice') {
                              createInvoicePageController.clientNameController
                                  .clear();
                              createInvoicePageController.emailController.clear();
                              createInvoicePageController.phoneNumberController
                                  .clear();
                              createInvoicePageController.streetAddressController
                                  .clear();
                              createInvoicePageController.cityController.clear();
                              createInvoicePageController.stateController.clear();
                              createInvoicePageController.gstNumberController
                                  .clear();
                              createInvoicePageController.postalCodeController
                                  .clear();
                              createInvoicePageController.countryController
                                  .clear();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => AddClientPageView(
                                    // controller: createInvoicePageController,
                                    page: widget.page!,
                                  ),
                                ),
                              );
                            } else if (widget.page == 'Estimate') {
                              createEstimatePageController.clientNameController
                                  .clear();
                              createEstimatePageController.emailController
                                  .clear();
                              createEstimatePageController.phoneNumberController
                                  .clear();
                              createEstimatePageController.streetAddressController
                                  .clear();
                              createEstimatePageController.cityController.clear();
                              createEstimatePageController.stateController
                                  .clear();
                              createEstimatePageController.gstNumberController
                                  .clear();
                              createEstimatePageController.postalCodeController
                                  .clear();
                              createEstimatePageController.countryController
                                  .clear();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => AddClientPageView(
                                    // controller: createEstimatePageController,
                                    page: widget.page!,
                                  ),
                                ),
                              );
                            } else if (widget.page == 'Delivery') {
                              createDeliveryNotePageController
                                  .clientNameController
                                  .clear();
                              createDeliveryNotePageController.emailController
                                  .clear();
                              createDeliveryNotePageController
                                  .phoneNumberController
                                  .clear();
                              createDeliveryNotePageController
                                  .streetAddressController
                                  .clear();
                              createDeliveryNotePageController.cityController
                                  .clear();
                              createDeliveryNotePageController.stateController
                                  .clear();
                              createDeliveryNotePageController.gstNumberController
                                  .clear();
                              createDeliveryNotePageController
                                  .postalCodeController
                                  .clear();
                              createDeliveryNotePageController.countryController
                                  .clear();
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => AddClientPageView(
                                    // controller: createDeliveryNotePageController,
                                    page: widget.page!,
                                  ),
                                ),
                              );
                            }
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Assets.icons.addFill.svg(),
                              Gap(8.w),
                              Text(
                                'Add New Client',
                                style: TextStyles.semiBold(
                                  16.sp,
                                  fontColor: AppColors.grey929da9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),*/
                Expanded(
                  child: StreamBuilder<AllClientsOfBusinessDTO>(
                      stream: clientDataStream,
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return const Text('Error fetching data');
                        } else if (snapshot.hasData) {
                          return searchedClient.isNotEmpty
                              ? Scrollbar(
                                  child: ListView.separated(
                                    padding: const EdgeInsets.only(
                                        top: 10, bottom: 10),
                                    shrinkWrap: true,
                                    separatorBuilder:
                                        (BuildContext context, int index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20.w),
                                        child: const Divider(
                                            color: AppColors.f1f1f1),
                                      );
                                    },
                                    itemCount: searchedClient.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      BusinessClient data =
                                          searchedClient[index];
                                      return InkWell(
                                        onTap: () {
                                          selectClient(data);
                                          setState(() {});
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 15.sp),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              (widget.page == 'ClientReport')
                                                  ? CustomCheckbox(
                                                      size: 18.sp,
                                                      value: isClientSelected(
                                                          data),
                                                      activeColor:
                                                          AppColors.green,
                                                      onChanged: (newVal) {
                                                        selectClient(data);
                                                      },
                                                    )
                                                  : Icon(
                                                      isClientSelected(data)
                                                          ? Icons
                                                              .radio_button_checked
                                                          : Icons
                                                              .radio_button_off,
                                                      color:
                                                          isClientSelected(data)
                                                              ? AppColors.green
                                                              : AppColors
                                                                  .grey929da9,
                                                      size: 24.sp,
                                                    ),
                                              Gap(12.w),
                                              CircleAvatar(
                                                radius: 25.r,
                                                backgroundColor:
                                                    getRandomColor(),
                                                child: Text(
                                                  appController.getFirstLetter(
                                                      data.name ?? ''),
                                                  style: TextStyles.bold(
                                                    16.sp,
                                                    fontColor: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                              Gap(10.w),
                                              Expanded(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      data.name ?? '',
                                                      style: TextStyles.medium(
                                                        18.sp,
                                                        fontColor:
                                                            AppColors.black,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    (data.mobileNumber !=
                                                                null &&
                                                            data.mobileNumber!
                                                                .isNotEmpty)
                                                        ? Text(
                                                            searchedClient[
                                                                        index]
                                                                    .mobileNumber ??
                                                                '',
                                                            style: TextStyles
                                                                .medium(
                                                              16.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9,
                                                            ),
                                                          )
                                                        : const SizedBox
                                                            .shrink(),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : const Center(
                                  child: Text('No client found.'),
                                );
                        } else {
                          getAllClients();
                          return SizedBox(
                            height: 250.h,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                      }),
                ),
                Gap((widget.page == 'ClientReport') ? 104.h : 0.h),
              ],
            ),
            if (widget.page == 'ClientReport')
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                  color: Colors.transparent,
                  child: CommonButton(
                    radius: 10.r,
                    onPressed: () {
                      Get.back();
                    },
                    widget: Text(
                      'Add',
                      style: TextStyles.bold(20.sp, fontColor: AppColors.white),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
