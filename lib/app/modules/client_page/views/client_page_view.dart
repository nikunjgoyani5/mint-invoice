import 'dart:convert';
import 'dart:ui';

import '../../../data/ads_service/ad_label.dart';
import '../../../data/ads_service/ads_service.dart';
import '../../../service/money_formatter.dart';
import '../../../theme/common_widget/custom_check_box/custom_checkbox.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

import '../../../../main.dart';
import '../../../data/models/all_clients_of_business_response_model.dart';
import '../../../service/contacts/contact_utils.dart';
import '../../../theme/common_widget/common_app_dialogs.dart';
import '../controllers/client_page_controller.dart';
import '../../../../exports.dart';
import 'client_detail_page.dart';
import 'create_client_page.dart';

class ClientPageView extends GetView<ClientPageController> {
  const ClientPageView({super.key});

  @override
  Widget build(BuildContext context) {
    ProgressLoader pl = ProgressLoader(context, isDismissible: true);
    return GetBuilder<ClientPageController>(initState: (state) {
      Get.put(ClientPageController());
    }, builder: (ctrl) {
      return GestureDetector(
        onTap: () {
          appController.closeKeyboard();
        },
        child: Scaffold(
            backgroundColor: AppColors.webBg,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              leading: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Center(child: Assets.icons.backArrow.svg()),
              ),
              title: Text(
                'Client',
                style: TextStyles.semiBold(
                  20.sp,
                  fontColor: AppColors.blueShade2nd,
                ),
              ),
              actions: [
                if (!controller.isSearchOpen)
                  IconButton(
                    onPressed: () async {
                      controller.openSearchField();
                      controller.update();
                    },
                    icon: Assets.icons.search.svg(),
                  ),
              ],
            ),
            bottomNavigationBar: Stack(
              children: [
                Positioned.fill(
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                          sigmaX: 5, sigmaY: 5), // Adjust the blur intensity
                      child: Container(
                        color: Colors.black
                            .withOpacity(0), // Transparent to show the blur
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonButton(
                          color: AppColors.blueShade2nd,
                          radius: 40.r,
                          onPressed: () async {
                            HapticFeedback.vibrate();
                            if (await FlutterContacts.requestPermission(
                                readonly: true)) {
                              ctrl.contactsList =
                                  await ContactUtils.getContact();
                              if (ctrl.contactsList.isNotEmpty) {
                                int i = 0;
                                controller.finalContactList.clear();
                                controller.selectedFinalContactList.clear();
                                controller.isAllSelected = false;
                                controller.update();
                                for (var contact in controller.contactsList) {
                                  i++;
                                  controller.finalContactList.add(
                                      ClientRequestModel(
                                          id: i,
                                          mobileNumber:
                                              contact.phones.isNotEmpty
                                                  ? contact.phones[0].number
                                                  : '',
                                          name:
                                              '${contact.name.first} ${contact.name.last}',
                                          countryCode: '',
                                          email: contact.emails.isNotEmpty
                                              ? contact.emails[0].address
                                              : '',
                                          phoneCode: allCountries
                                              .firstWhere(
                                                (c) =>
                                                    c.code.toLowerCase() ==
                                                    (appController
                                                                .selectedBusiness
                                                                ?.countryCode ??
                                                            'IN')
                                                        .toLowerCase(),
                                                orElse: () => allCountries
                                                    .firstWhere((c) =>
                                                        c.code.toLowerCase() ==
                                                        'in'),
                                              )
                                              .dialCode,
                                          business: appController
                                              .selectedBusiness?.id));
                                }
                                Get.bottomSheet(
                                  MultiContactSelectionSheet(
                                    finalContactLis: ctrl.finalContactList,
                                    onContactSelected: (value) {
                                      controller.update();
                                    },
                                    onTapAdd: () async {
                                      if (ctrl.selectedFinalContactList
                                          .isNotEmpty) {
                                        await ctrl.createBulkClient(pl);
                                      }
                                      Get.back();
                                    },
                                  ),
                                  isScrollControlled: true,
                                );
                              }
                            } else {
                              showPermissionAlert(
                                title: 'Contact permission',
                                message:
                                    'Your device contact permission permanently denied.\n Please turn it on manually.',
                                iconName: Assets.icons.client.svg(),
                              );
                            }
                          },
                          widget: Text.rich(TextSpan(
                              text: 'Add Client in ',
                              style: TextStyles.regular(17.sp,
                                  fontColor: AppColors.white),
                              children: [
                                TextSpan(
                                  text: 'Bulk ',
                                  style: TextStyles.regular(17.sp,
                                      fontColor: AppColors().dynamicThemeColor),
                                ),
                                TextSpan(
                                  text: '+',
                                  style: TextStyles.regular(17.sp,
                                      fontColor: AppColors.white),
                                )
                              ]))
                          // Text(
                          //   'Add Client in Bulk + ',
                          //   style: TextStyles.regular(17.sp,
                          //       fontColor: AppColors.white),
                          // )
                          ),
                    ),
                    const Gap(10),
                    Expanded(
                      child: CommonButton(
                          color: AppColors().dynamicThemeColor,
                          radius: 40.r,
                          onPressed: () {
                            HapticFeedback.vibrate();
                            Get.to(() => const CreateClientPageView());
                          },
                          widget: Text(
                            'Add Client Manually +',
                            style: TextStyles.regular(17.sp,
                                fontColor: AppColors.white),
                          )),
                    ),
                  ],
                ).paddingSymmetric(vertical: 15.h, horizontal: 25.w),
              ],
            ),
            body: StreamBuilder<AllClientsOfBusinessDTO>(
              stream: controller.clientDataStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.sp),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Visibility(
                            visible: controller.isSearchOpen,
                            child: Padding(
                              padding: EdgeInsets.only(top: 10.h),
                              child: CommonTextField(
                                hintText: 'Search...',
                                fillColor: AppColors.white,
                                controller: controller.searchController,
                                focusNode: controller.searchFocusNode,
                                prefixIcon: SizedBox(
                                  height: 18.sp,
                                  width: 18.sp,
                                  child:
                                      Center(child: Assets.icons.search.svg()),
                                ),
                                onChanged: (newVal) async {
                                  controller.searchClient(newVal);
                                  if (newVal.isEmpty) {
                                    controller.isSearchOpen = false;
                                    controller.update();
                                  }
                                },
                              ),
                            ),
                          ),
                          Gap(10.h),
                          controller.searchedClient.isEmpty
                              ? Center(
                                  heightFactor: 3.5.sp,
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 5.w),
                                    child: SizedBox(
                                      height: 200.h,
                                      child: Lottie.asset(
                                          'assets/animation/No_Data_Found.zip',
                                          fit: BoxFit.cover),
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  shrinkWrap: true,
                                  separatorBuilder:
                                      (BuildContext context, int index) =>
                                          Gap(20.h),
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: controller.searchedClient.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return GestureDetector(
                                      onTap: () async {
                                        await adService.showInterAds(() async {
                                          await Get.to(
                                            () => ClientDetailPage(
                                              clientId: controller
                                                  .searchedClient[index].id!,
                                              client: controller
                                                  .searchedClient[index],
                                            ),
                                          );
                                        }, AdsLabel.clientIntrestitial);
                                      },
                                      onLongPress: () {
                                        appController.closeKeyboard();
                                        controller.searchController.clear();
                                        controller.openActionSheet(
                                            controller.searchedClient[index],
                                            pl);
                                      },
                                      child: Container(
                                        height: 85.h,
                                        margin: (controller
                                                    .searchedClient[index].id ==
                                                controller
                                                    .searchedClient.last.id)
                                            ? EdgeInsets.only(bottom: 10.h)
                                            : null,
                                        width: Get.width,
                                        decoration: BoxDecoration(
                                            color: AppColors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            boxShadow: const [
                                              BoxShadow(
                                                  color:
                                                      AppColors.tileBoxShadow,
                                                  spreadRadius: 0,
                                                  blurRadius: 0,
                                                  offset: Offset(0, 3)),
                                            ]),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 22.sp),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 25.r,
                                                      backgroundColor:
                                                          getRandomColor(),
                                                      child: Text(
                                                        appController
                                                            .getFirstLetter(
                                                          ctrl
                                                                  .searchedClient[
                                                                      index]
                                                                  .name ??
                                                              '',
                                                        ),
                                                        style: TextStyles.bold(
                                                          16.sp,
                                                          fontColor:
                                                              AppColors.white,
                                                        ),
                                                      ),
                                                    ),
                                                    Gap(13.w),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            controller
                                                                    .searchedClient[
                                                                        index]
                                                                    .name ??
                                                                '',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyles
                                                                .semiBold(
                                                              16.sp,
                                                              fontColor: AppColors
                                                                  .blueShade2nd,
                                                            ),
                                                          ),
                                                          Text(
                                                            '${controller.searchedClient[index].totalInvoices} Invoice',
                                                            style: TextStyles
                                                                .medium(
                                                              14.sp,
                                                              fontColor: AppColors
                                                                  .grey929da9,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Gap(10.w),
                                              Expanded(
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text(
                                                    '${appController.currencySymbolOnly}${moneyFormatter(controller.searchedClient[index].totalAmount)}',
                                                    // '${appController.currencySymbolOnly}${controller.searchedClient[index].totalAmount?.toStringAsFixed(2)}',
                                                    style: TextStyles.semiBold(
                                                        16.sp,
                                                        fontColor: AppColors()
                                                            .dynamicThemeColor),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ],
                      ),
                    ),
                  );
                } else {
                  controller.getAllClients();
                  return const Center(
                      child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator()));
                }
              },
            )),
      );
    });
  }
}

class MultiContactSelectionSheet extends StatefulWidget {
  final List<ClientRequestModel> finalContactLis;
  final Function(Contact) onContactSelected;
  final Function onTapAdd;

  const MultiContactSelectionSheet(
      {super.key,
      required this.finalContactLis,
      required this.onContactSelected,
      required this.onTapAdd});

  @override
  State<MultiContactSelectionSheet> createState() =>
      _MultiContactSelectionSheetState();
}

class _MultiContactSelectionSheetState
    extends State<MultiContactSelectionSheet> {
  List<ClientRequestModel> selectedClient = [];
  List<ClientRequestModel> searchContactList = [];
  TextEditingController searchController = TextEditingController();

  void searchUnit(String searchText) {
    try {
      // Ensure the list is initialized and not null
      if (widget.finalContactLis.isEmpty) {
        log('SEARCH Unit :: No contacts available to search.');
        searchContactList = [];
        setState(() {}); // Trigger UI update
        return;
      }

      // Create a list to hold search results
      List<ClientRequestModel> results;

      if (searchText.trim().isEmpty) {
        // If the search text is empty, show the full list
        results = List.from(widget.finalContactLis);
      } else {
        // Filter list based on search text
        results = widget.finalContactLis.where((ele) {
          // Ensure the name is not null and convert to lowercase
          final name = ele.name?.toLowerCase() ?? '';
          return name.contains(searchText.trim().toLowerCase());
        }).toList();
      }

      // Update the searchContactList and refresh the UI
      searchContactList = results;
      log(jsonEncode(searchContactList));

      // Debugging: Log the filtered results
      log('Filtered Results: ${results.map((e) => e.name).toList()}');

      setState(() {});
    } catch (e, stackTrace) {
      log('SEARCH Unit :: ERROR => $e\nStack Trace: $stackTrace');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClientPageController>(builder: (ctrl) {
      return Padding(
        padding: const EdgeInsets.only(top: 50),
        child: CommonBottomSheet(
          color: AppColors.white,
          height: MediaQuery.of(context).size.height - 50,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonTextField(
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: AppColors.grey929da9,
                        size: 25.sp,
                      ),
                      onChanged: (newVal) async {
                        ctrl.isAllSelected = false;
                        if (ctrl.isAllSelected == true) {
                          for (var element in ctrl.finalContactList) {
                            element.isSelected = false;
                          }
                        }
                        // if (newVal.isNotEmpty) {
                        searchUnit(newVal);
                        // }

                        ctrl.update();
                        setState(() {});
                      },
                      fillColor: AppColors.white,
                      hintText: 'Search Contact',
                      controller: searchController)
                  .paddingSymmetric(horizontal: 10),
              if (searchController.text.isEmpty)
                Row(
                  children: [
                    CustomCheckbox(
                      size: 16,
                      activeColor: Colors.green,
                      checkColor: Colors.white,
                      value: ctrl.isAllSelected,
                      onChanged: (bool? newValue) {
                        ctrl.isAllSelected = newValue!;
                        for (var element in ctrl.finalContactList) {
                          element.isSelected = newValue;
                        }
                        ctrl.selectAllClients();

                        ctrl.update();
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Select All',
                      style: TextStyles.semiBold(
                        18.sp,
                      ),
                    ),
                  ],
                ).paddingAll(15.w),
              searchContactList.isNotEmpty
                  ? Expanded(
                      child: Scrollbar(
                        child: ListView.builder(
                          shrinkWrap: true,
                          padding: const EdgeInsets.only(bottom: 10),
                          itemCount: searchContactList.length,
                          itemBuilder: (context, index) {
                            ClientRequestModel client =
                                searchContactList[index];
                            return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    ctrl.isAllSelected = false;
                                    ctrl.update();
                                    if (searchContactList[index].isSelected ==
                                        true) {
                                      searchContactList[index].isSelected =
                                          false;
                                      ctrl.selectedFinalContactList
                                          .remove(client);
                                    } else {
                                      searchContactList[index].isSelected =
                                          true;
                                      ctrl.selectedFinalContactList.add(client);
                                    }
                                    log(ctrl.selectedFinalContactList
                                        .toString());
                                    ctrl.update();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(15.sp),
                                    height: 80,
                                    child: Row(
                                      children: [
                                        CustomCheckbox(
                                          size: 16,
                                          activeColor: Colors.green,
                                          checkColor: Colors.white,
                                          value: searchContactList[index]
                                                  .isSelected ??
                                              false,
                                          onChanged: (value) {
                                            searchContactList[index]
                                                .isSelected = value;

                                            if (value) {
                                              ctrl.selectedFinalContactList
                                                  .add(client);
                                            } else {
                                              ctrl.selectedFinalContactList
                                                  .remove(client);
                                            }
                                            log(ctrl.selectedFinalContactList
                                                .toString());
                                            ctrl.update();
                                            setState(() {});
                                          },
                                        ),
                                        Gap(15.w),
                                        CircleAvatar(
                                          radius: 25.r,
                                          backgroundColor: getRandomColor(),
                                          child: Text(
                                            appController.getFirstLetter(
                                              searchContactList[index].name ??
                                                  '',
                                            ),
                                            style: TextStyles.bold(
                                              16.sp,
                                              fontColor: AppColors.white,
                                            ),
                                          ),
                                        ),
                                        Gap(10.w),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${searchContactList[index].name}',
                                              style: TextStyles.medium(
                                                18.sp,
                                                fontColor: AppColors.black,
                                              ),
                                            ),
                                            Text(
                                              searchContactList[index]
                                                      .mobileNumber ??
                                                  '',
                                              style: TextStyles.medium(
                                                16.sp,
                                                fontColor: AppColors.grey929da9,
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Divider(
                                  height: 1.sp,
                                  color: AppColors.f1f1f1,
                                ),
                                // CheckboxListTile(
                                //   controlAffinity:
                                //       ListTileControlAffinity.leading,
                                //   side: const BorderSide(width: 2),
                                //   contentPadding:
                                //       const EdgeInsets.symmetric(
                                //           horizontal: 0),
                                //   activeColor: Colors.green,
                                //   checkColor: Colors.white,
                                //   value: searchContactList[index]
                                //           .isSelected ??
                                //       false,
                                //   onChanged: (value) {
                                //     searchContactList[index].isSelected =
                                //         value;

                                //     if (value!) {
                                //       ctrl.selectedFinalContactList
                                //           .add(client);
                                //     } else {
                                //       ctrl.selectedFinalContactList
                                //           .remove(client);
                                //     }
                                //     log(ctrl.selectedFinalContactList
                                //         .toString());
                                //     ctrl.update();
                                //     setState(() {});
                                //   },
                                //   title: Container(
                                //     height: 60,
                                //     decoration: const BoxDecoration(
                                //       color: AppColors.white,
                                //     ),
                                //     child: Column(
                                //       children: [
                                //         Container(
                                //           width: double.infinity,
                                //           padding:
                                //               const EdgeInsets.all(10),
                                //           child: Align(
                                //             alignment:
                                //                 Alignment.centerLeft,
                                //             child: ListTile(
                                //               minTileHeight: 40,
                                //               minVerticalPadding: 0.0,
                                //               contentPadding:
                                //                   EdgeInsets.zero,
                                //               leading: CircleAvatar(
                                //                 radius: 20.r,
                                //                 backgroundColor:
                                //                     getRandomColor(),
                                //                 child: Text(
                                //                   appController
                                //                       .getFirstLetter(
                                //                     searchContactList[
                                //                                 index]
                                //                             .name ??
                                //                         '',
                                //                   ),
                                //                   style:
                                //                       TextStyles.regular(
                                //                     16.sp,
                                //                     fontColor:
                                //                         AppColors.white,
                                //                   ),
                                //                 ),
                                //                 // child: Assets.icons.person
                                //                 //     .svg(height: 20, width: 20),
                                //               ),
                                //               title: Text(
                                //                 '${searchContactList[index].name}',
                                //                 style: TextStyles.regular(
                                //                   18.sp,
                                //                   fontColor:
                                //                       AppColors.black,
                                //                 ),
                                //               ),
                                //               subtitle: Text(
                                //                 searchContactList[index]
                                //                         .mobileNumber ??
                                //                     '',
                                //                 style: TextStyles.medium(
                                //                   14.sp,
                                //                   fontColor: AppColors
                                //                       .grey929da9,
                                //                 ),
                                //               ),
                                //             ),
                                //           ),
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                // const Divider(height: 0),
                              ],
                            );
                          },
                        ),
                      ),
                    )
                  : Expanded(
                      child: Scrollbar(
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 10),
                          itemCount: ctrl.finalContactList.length,
                          itemBuilder: (context, index) {
                            ClientRequestModel client =
                                ctrl.finalContactList[index];
                            return Column(children: [
                              GestureDetector(
                                onTap: () {
                                  ctrl.isAllSelected = false;
                                  ctrl.update();
                                  if (ctrl.finalContactList[index].isSelected ==
                                      true) {
                                    ctrl.finalContactList[index].isSelected =
                                        false;
                                    ctrl.selectedFinalContactList
                                        .remove(client);
                                  } else {
                                    ctrl.finalContactList[index].isSelected =
                                        true;
                                    ctrl.selectedFinalContactList.add(client);
                                  }
                                  log(ctrl.selectedFinalContactList.toString());
                                  ctrl.update();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(15.sp),
                                  height: 80,
                                  child: Row(
                                    children: [
                                      CustomCheckbox(
                                        size: 16,
                                        activeColor: Colors.green,
                                        checkColor: Colors.white,
                                        value: ctrl.finalContactList[index]
                                                .isSelected ??
                                            false,
                                        onChanged: (value) {
                                          ctrl.finalContactList[index]
                                              .isSelected = value;
                                          if (value) {
                                            ctrl.selectedFinalContactList
                                                .add(client);
                                          } else {
                                            ctrl.selectedFinalContactList
                                                .remove(client);
                                          }
                                          log(ctrl.selectedFinalContactList
                                              .toString());
                                          ctrl.update();
                                        },
                                      ),
                                      Gap(15.w),
                                      CircleAvatar(
                                        radius: 25.r,
                                        backgroundColor: getRandomColor(),
                                        child: Text(
                                          appController.getFirstLetter(
                                            ctrl.finalContactList[index].name ??
                                                '',
                                          ),
                                          style: TextStyles.bold(
                                            16.sp,
                                            fontColor: AppColors.white,
                                          ),
                                        ),
                                      ),
                                      Gap(10.w),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${ctrl.finalContactList[index].name}',
                                            style: TextStyles.medium(
                                              18.sp,
                                              fontColor: AppColors.black,
                                            ),
                                          ),
                                          Text(
                                            ctrl.finalContactList[index]
                                                    .mobileNumber ??
                                                '',
                                            style: TextStyles.medium(
                                              16.sp,
                                              fontColor: AppColors.grey929da9,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Divider(
                                height: 1.sp,
                                color: AppColors.f1f1f1,
                              ),
                            ]);
                            // Column(
                            //   children: [
                            //     CheckboxListTile(
                            //       controlAffinity:
                            //           ListTileControlAffinity.leading,
                            //       contentPadding:
                            //           const EdgeInsets.symmetric(
                            //               horizontal: 0),
                            //       activeColor: Colors.green,
                            //       checkColor: Colors.white,
                            //       value: ctrl.finalContactList[index]
                            //               .isSelected ??
                            //           false,
                            //       onChanged: (value) {
                            //         ctrl.finalContactList[index]
                            //             .isSelected = value;
                            //         if (value!) {
                            //           ctrl.selectedFinalContactList
                            //               .add(client);
                            //         } else {
                            //           ctrl.selectedFinalContactList
                            //               .remove(client);
                            //         }
                            //         log(ctrl.selectedFinalContactList
                            //             .toString());
                            //         ctrl.update();
                            //       },
                            //       title: Container(
                            //         height: 60,
                            //         decoration: const BoxDecoration(
                            //           color: AppColors.white,
                            //         ),
                            //         child: Column(
                            //           children: [
                            //             Container(
                            //               width: double.infinity,
                            //               padding:
                            //                   const EdgeInsets.all(10),
                            //               child: Align(
                            //                 alignment:
                            //                     Alignment.centerLeft,
                            //                 child: ListTile(
                            //                   minTileHeight: 40,
                            //                   minVerticalPadding: 0.0,
                            //                   contentPadding:
                            //                       EdgeInsets.zero,
                            //                   leading: CircleAvatar(
                            //                     radius: 20.r,
                            //                     backgroundColor:
                            //                         getRandomColor(),
                            //                     child: Text(
                            //                       appController
                            //                           .getFirstLetter(
                            //                         ctrl
                            //                                 .finalContactList[
                            //                                     index]
                            //                                 .name ??
                            //                             '',
                            //                       ),
                            //                       style:
                            //                           TextStyles.regular(
                            //                         16.sp,
                            //                         fontColor:
                            //                             AppColors.white,
                            //                       ),
                            //                     ),
                            //                     // child: Assets.icons.person
                            //                     //     .svg(height: 20, width: 20),
                            //                   ),
                            //                   title: Text(
                            //                     '${ctrl.finalContactList[index].name}',
                            //                     style: TextStyles.regular(
                            //                       18.sp,
                            //                       fontColor:
                            //                           AppColors.black,
                            //                     ),
                            //                   ),
                            //                   subtitle: Text(
                            //                     ctrl
                            //                             .finalContactList[
                            //                                 index]
                            //                             .mobileNumber ??
                            //                         '',
                            //                     style: TextStyles.medium(
                            //                       14.sp,
                            //                       fontColor: AppColors
                            //                           .grey929da9,
                            //                     ),
                            //                   ),
                            //                 ),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     ),
                            //     const Divider(height: 0),
                            //   ],
                            // );
                          },
                        ),
                      ),
                    ),
              CommonButton(
                onPressed: /*ctrl.selectedFinalContactList.isEmpty
                    ? null
                    :*/
                    () {
                  widget.onTapAdd.call();
                },
                widget: Text(
                  'Add',
                  style: TextStyles.semiBold(
                    20.sp,
                    fontColor: AppColors.white,
                  ),
                ),
                color: AppColors().dynamicThemeColor,
              ).paddingSymmetric(vertical: 10, horizontal: 20)
            ],
          ),
        ),
      );
    });
  }
}
