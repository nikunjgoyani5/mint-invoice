part of '../settings_page_view.dart';

class MyTeamPage extends StatefulWidget {
  const MyTeamPage({super.key});

  @override
  State<MyTeamPage> createState() => _MyTeamPageState();
}

class _MyTeamPageState extends State<MyTeamPage> {
  StreamController<TeamMemberModel> teamMemberStreamController =
      StreamController<TeamMemberModel>();
  Stream<TeamMemberModel> get temMemberDataStream =>
      teamMemberStreamController.stream;
  FocusNode searchMyTeamFocusNode = FocusNode();

  List<TeamMemberData> teamMemberData = [];
  List<TeamMemberData> searchedTeamMember = [];

  Future getAllTeamMemberList() async {
    try {
      if (StorageService.getBusinessId() == '') return;
      final res = await TeamMemberRepository.getAllTeamMember(
        id: StorageService.getBusinessId(),
      );
      teamMemberData = res?.data ?? [];
      searchedTeamMember = teamMemberData;
      teamMemberStreamController.sink.add(res!);
    } catch (e) {
      log(e.toString());
    }
  }

  searchTeamMember(String searchText) {
    try {
      if (searchText.isEmpty) {
        searchedTeamMember = teamMemberData;
      } else {
        searchedTeamMember = teamMemberData
            .where((element) =>
                element.name!.toLowerCase().contains(searchText.toLowerCase()))
            .toList();
      }
      setState(() {});
    } catch (e) {
      log('SEARCH PRODUCT ERROR => $e');
    }
  }

  @override
  void dispose() {
    teamMemberStreamController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsPageController>(builder: (controller) {
      return Scaffold(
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
            'My Team',
            style: TextStyles.semiBold(20.spMax,
                fontColor: AppColors.blueShade2nd),
          ),
          actions: [
            if (!controller.isSearchEnable && searchedTeamMember.isNotEmpty)
              IconButton(
                onPressed: () {
                  searchMyTeamFocusNode.requestFocus();
                  controller.isSearchEnable = !controller.isSearchEnable;
                  if (controller.isSearchEnable == false) {
                    controller.searchController.clear();
                    searchedTeamMember = teamMemberData;
                  }
                  controller.update();
                },
                icon: Assets.icons.search.svg(),
              )
          ],
        ),
        floatingActionButton: InkWell(
            borderRadius: BorderRadius.circular(35.r),
            onTap: () async {
              await controller.onPressedCreateNewTeamMember();
              await getAllTeamMemberList();
              // setState(() {});
            },
            child: Assets.images.addNewTeamMemberDark.svg()),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: StreamBuilder<TeamMemberModel>(
          stream: temMemberDataStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            } else if (snapshot.hasData) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Visibility(
                      visible: controller.isSearchEnable,
                      child: Padding(
                        padding:
                            EdgeInsets.only(top: 10.h, left: 20.w, right: 20.w),
                        child: CommonTextField(
                          hintText: 'Search...',
                          fillColor: AppColors.white,
                          controller: controller.searchController,
                          focusNode: searchMyTeamFocusNode,
                          prefixIcon: SizedBox(
                            height: 18.sp,
                            width: 18.sp,
                            child: Center(child: Assets.icons.search.svg()),
                          ),
                          onChanged: (newVal) async {
                            await searchTeamMember(newVal);
                            if (newVal.isEmpty) {
                              controller.isSearchEnable = false;
                              controller.update();
                            }
                          },
                        ),
                      ),
                    ),
                    Gap(10.h),
                    searchedTeamMember.isEmpty
                        ? Center(
                            heightFactor: 22.h,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'No Member Found',
                                  style: TextStyles.bold(18.sp),
                                ),
                                Text(
                                  'You don’t have any member added',
                                  style: TextStyles.semiBold(16.sp,
                                      fontColor: AppColors.grey929da9),
                                ),
                              ],
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 10.h),
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) => Gap(12.h),
                              itemCount: searchedTeamMember.length,
                              itemBuilder: (context, i) {
                                return InkWell(
                                  onTap: () async {
                                    controller.selectedIndex = i;
                                    await controller
                                        .setTeamFormData(teamMemberData[i]);
                                  },
                                  onLongPress: () {
                                    controller.selectedIndex = i;
                                    controller.openEditDeleteBottomSheet(
                                      'My Team',
                                      teamMemberData[i].toJson(),
                                    );
                                  },
                                  child: Container(
                                      padding: EdgeInsets.all(15.sp),
                                      width: Get.width,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: const [
                                          BoxShadow(
                                              color: AppColors.tileBoxShadow,
                                              spreadRadius: 0,
                                              blurRadius: 0,
                                              offset: Offset(0, 3)),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  teamMemberData[i].name ?? '',
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyles.semiBold(
                                                      16.sp),
                                                ),
                                                Text(
                                                  teamMemberData[i].email ?? '',
                                                  style: TextStyles.medium(
                                                      14.sp,
                                                      fontColor:
                                                          AppColors.grey929da9),
                                                ),
                                                Gap(10.h),
                                                Container(
                                                  height: 25,
                                                  width: 65,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: (teamMemberData[i]
                                                                .role ==

                                                            /// NEEL
                                                            'owner')

                                                        /// ORIGINAL
                                                        // 'Owner')
                                                        ? AppColors()
                                                            .dynamicThemeColor
                                                        : AppColors.grey929da9,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    teamMemberData[i]
                                                            .role![0]
                                                            .toUpperCase() +
                                                        teamMemberData[i]
                                                            .role!
                                                            .substring(1)
                                                            .toLowerCase(),
                                                    // teamMemberData[i].role ??
                                                    //     '',
                                                    style: TextStyles.medium(
                                                        14.sp,
                                                        fontColor:
                                                            AppColors.white),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          Icon(
                                            Icons.keyboard_arrow_right,
                                            color:
                                                AppColors().dynamicThemeColor,
                                            size: 30.sp,
                                          )
                                        ],
                                      )),
                                );
                              },
                            ),
                          )
                  ],
                ),
              );
            } else {
              getAllTeamMemberList();
              return const Center(
                  child: SizedBox(
                      height: 50,
                      width: 50,
                      child: CircularProgressIndicator()));
            }
          },
        ),
      );
    });
  }
}
