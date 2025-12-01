import 'dart:async';

import 'package:Rasta_AI/services/course/model/course_entry_model.dart';
import 'package:Rasta_AI/services/course/ui/bottom_sheet_widget.dart';
import 'package:Rasta_AI/view/utility/dynamic_view.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';

import '../../../view/components/common_button.dart';
import '../../../view/components/common_text.dart';
import '../../../view/components/search_widget.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/app_images.dart';
import '../../../view/utility/constant_color.dart';
import '../../../view/utility/constants.dart';
import '../../profile/bloc/profile_bloc.dart';
import '../../profile/model/entry_mdel.dart';
import '../../profile/ui/profile_screen.dart';

import '../bloc/course_bloc.dart';
import '../model/course_model.dart';
import '../model/task_list_model.dart';
import 'course_form.dart';

class CourseMainList extends StatefulWidget {
  const CourseMainList({super.key});

  @override
  State<CourseMainList> createState() => _CourseMainListState();
}

class _CourseMainListState extends State<CourseMainList> {
  TaskBloc taskBloc = TaskBloc();
  CourseEntryModel courseEntryModel = CourseEntryModel();

  @override
  void initState() {
    super.initState();

    init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  init() async {
    await TaskBloc().getCategoryList();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      interNetCheck(context);
    });
  }

  bool isNetworkCheckFirstTime = true;
  late final StreamSubscription<List<ConnectivityResult>> subscription;
  interNetCheck(BuildContext context) async {
    subscription = Connectivity().onConnectivityChanged.listen((result) {
      if (result[0] == ConnectivityResult.none) {
        if (Constants.isNetworkShowFirstTime) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: const Duration(milliseconds: 1000),
                padding: EdgeInsets.symmetric(vertical: 8),
                content: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: Utils.getSize(26),
                      color: Colors.white,
                    ),
                    SizedBox(width: Utils.getSize(12)),
                    CommonText(text: "No Internet ! Try Again"),
                  ],
                ),
                backgroundColor: Color(0xffA7A7A7),
              ),
            );
          }
        }

        isNetworkCheckFirstTime = false;
      } else if (result[0] == ConnectivityResult.mobile ||
          result[0] == ConnectivityResult.wifi) {
        if (!isNetworkCheckFirstTime) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: const Duration(milliseconds: 1000),
                padding: EdgeInsets.symmetric(vertical: 8),
                content: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: Utils.getSize(26),
                      color: Colors.white,
                    ),
                    SizedBox(width: Utils.getSize(12)),
                    CommonText(text: "Back to Online"),
                  ],
                ),
                backgroundColor: Color(0xffA7A7A7),
              ),
            );
          }
        }
      }
    });
  }

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.bottomRight,
              transform: const GradientRotation(7),
              colors: <Color>[Colors.blue.shade100, Colors.yellow.shade300],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // SizedBox(height: Utils.getSize(20)),
              appBar(context),
              searchBox(),

              SizedBox(height: Utils.getSize(20)),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await taskBloc.getTaskList(dbCall: true, context: context);
                    if (courseEntryModel.categoryList.isEmpty) {
                      await TaskBloc().getCategoryList();
                    }
                    setState(() {});
                  },
                  child: list(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container appBar(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(Utils.getSize(24)),
      child: Row(
        children: [
          SizedBox(width: Utils.getSize(8)),
          Expanded(
            flex: 4,
            child: CommonText(
              text: "TaskList",
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          Expanded(
            flex: 0,
            child: InkWell(
              onTap: () async {
                DynamicView.showProgress("Loading Please wait", context);
                courseEntryModel.categoryList = await Result().selectAllData();
                DynamicView.dismissProgress();
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseFormPage(update: false),
                  ),
                );
                taskBloc.getTaskList(dbCall: true);
              },
              child: SizedBox(
                height: Utils.getSize(42.0),
                width: Utils.getSize(42.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.add),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            flex: 0,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
              child: SizedBox(
                height: Utils.getSize(42.0),
                width: Utils.getSize(42.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: CachedNetworkImage(
                    imageUrl:
                        ProfileEntryModel().profileModel.data?.avatar
                            .toString() ??
                        "",
                    fit: BoxFit.fill,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                    errorWidget: (context, url, error) =>
                        Image.asset(AppImage.profileDummy),
                    // Image.asset("assets/profile_dummy.png"),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget searchBox() {
    return SearchBoxWidget(
      searchController: searchController,
      hintText: "Search",
      isFilterShow: false,
      onChanged: (value) {
        showClearButton(value);
        // taskBloc.ddFilter.searchText = value;
        if (Utils.checkString(value)) {
          taskBloc.getTaskList(dbCall: false, context: context);
        }
        taskBloc.getTaskList(
          dbCall: false,
          context: context,
          searchText: value,
        );
      },
      suffix: !Utils.checkString(searchController.text.toString())
          ? InkWell(
              onTap: () {
                searchController.text = "";
                taskBloc.getTaskList(
                  dbCall: false,
                  context: context,
                  searchText: searchController.text,
                );
                setState(() {});
              },
              child: Icon(Icons.cancel_outlined),
            )
          : null,
      filterColor: ConstantColors.black,
      onFilter: () async {},
    );
  }

  bool cleartext = false;

  void showClearButton(String value) {
    if (value.isNotEmpty) {
      cleartext = true;
    } else {
      cleartext = false;
    }
    setState(() {});
  }

  int filterCount = 0;
  Map<String, List<String>> selectedItems = {
    // 'geofencing': ['Pending', 'Completed'],
    // 'state': ['Maharashtra'],
    // 'village': ['Saswad'],
  };

  list() {
    return StreamBuilder<List<CourseModel>>(
      stream: taskBloc.mainListBS.stream,
      initialData: null,
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          taskBloc.getTaskList(dbCall: true, context: context);
          return Center(
            child: SizedBox(
              height: 40,
              width: 40,
              child: CircularProgressIndicator(),
            ),
          );
        } else if (snapshot.data!.isNotEmpty) {
          return ListView.builder(
            shrinkWrap: true,

            physics: const AlwaysScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  singleItem(snapshot.data![index], index),
                  if (index == snapshot.data!.length - 1)
                    SizedBox(height: Utils.getSize(60)),
                ],
              );
            },
            itemCount: snapshot.data!.length,
          );
        } else if (snapshot.data!.isEmpty) {
          return ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return Center(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: Utils.getSize(16)),
                      child: CommonText(
                        text: "No Record Found",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height / 1.7),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: CommonButton(
                        onPressed: () async {
                          DynamicView.showProgress(
                            "Loading Please wait",
                            context,
                          );
                          courseEntryModel.categoryList = await Result()
                              .selectAllData();
                          DynamicView.dismissProgress();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CourseFormPage(update: false),
                            ),
                          );
                        },
                        label: "Add Course",
                        labelColor: ConstantColors.textColorDark,
                        buttonColor: Colors.transparent,
                        buttonBorderColor: Colors.transparent,
                      ),
                    ),
                  ],
                ),
              );
            },
            itemCount: 1,
          );
        } else {
          return SizedBox(
            height: 50,
            width: 50,
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  singleItem(CourseModel model, int index) {
    return InkWell(
      onTap: () async {
        deleteEditBottomSheet(context, model.androidID.toString(), model);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: Utils.getSize(16)),
            decoration: BoxDecoration(
              color: ConstantColors.white,
              borderRadius: BorderRadius.circular(Utils.getSize(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(Utils.getSize(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: Utils.getSize(04.0)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          !Utils.checkString(model.title.toString())
                              ? CommonText(
                                  text: "Title :   ",
                                  fontWeight: FontWeight.bold,
                                )
                              : SizedBox(),
                          Expanded(
                            child: CommonText(
                              text: Utils.getBlankIfNull(
                                model.title.toString(),
                              ),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,

                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: Utils.getSize(08.0)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          !Utils.checkString(model.category.toString())
                              ? CommonText(
                                  text: "category :   ",
                                  fontWeight: FontWeight.bold,
                                )
                              : SizedBox(),
                          Expanded(
                            child: CommonText(
                              text: Utils.getBlankIfNull(
                                model.category.toString(),
                              ),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: Utils.getSize(08.0)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          !Utils.checkString(model.score.toString())
                              ? CommonText(
                                  text: "Score :   ",
                                  fontWeight: FontWeight.bold,
                                )
                              : SizedBox(),
                          Expanded(
                            child: CommonText(
                              text: Utils.getBlankIfNull(
                                model.score.toString(),
                              ),
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: Utils.getSize(04.0)),
                    ],
                  ),
                ),
                Divider(
                  height: 1,
                  color: ConstantColors.black.withOpacity(0.1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void deleteEditBottomSheet(
    BuildContext context,
    String taskID,
    CourseModel model,
  ) {
    showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Utils.getSize(12)),
                      topRight: Radius.circular(Utils.getSize(12)),
                    ),
                    // color: ConstantColors.white,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(Utils.getSize(24.0)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            SizedBox(height: Utils.getSize(24)),
                            Center(
                              child: Container(
                                padding: EdgeInsets.all(Utils.getSize(24.0)),
                                height:
                                    MediaQuery.of(context).size.height * 0.35,
                                decoration: BoxDecoration(
                                  color: ConstantColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),

                                child: Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                        CategorySelectionBottomSheet.show(
                                          context,
                                          model: model,
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Icon(Icons.add_chart),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: CommonText(
                                              text: "Course Details",
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      child: Divider(),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        Navigator.pop(context);
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                CourseFormPage(update: false),
                                          ),
                                        );
                                        taskBloc.getTaskList(dbCall: true);
                                      },
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Icon(Icons.add_chart),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: CommonText(
                                              text: "Create Course",
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      child: Divider(),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        if (courseEntryModel
                                            .categoryList
                                            .isEmpty) {
                                          courseEntryModel.categoryList =
                                              await Result().selectAllData();
                                        }
                                        Navigator.pop(context);
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                CourseFormPage(
                                                  model: model,
                                                  update: true,
                                                ),
                                          ),
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Icon(Icons.edit_document),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: CommonText(
                                              text: "Update Course",
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      child: Divider(),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        Navigator.pop(context);
                                        await deleteAsked(
                                          model.androidID.toString(),
                                        );
                                        taskBloc.getTaskList(dbCall: true);
                                        setState(() {});
                                      },
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Icon(Icons.delete_forever),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: CommonText(
                                              text: "Delete Course",
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Divider(),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: Utils.getSize(24)),
                            Container(
                              width: double.infinity,

                              child: CommonButton(
                                label: "Cancel",
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    ).whenComplete(() {
      setState(() {});
    });
  }

  deleteAsked(String taskID) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async {
          Utils.showToast("Close dialog first");

          return false;
        },
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: ConstantColors.white,
                borderRadius: BorderRadius.circular(16), // Rounded corners
                border: Border.all(
                  color: Colors.black, // Border color
                  width: 1, // Border width
                ),
              ),
              padding: EdgeInsets.all(Utils.getSize(14.0)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  CommonText(
                    text: "Are you Sure",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                  SizedBox(height: Utils.getSize(10)),
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 50,
                    color: Colors.red,
                  ),
                  SizedBox(height: Utils.getSize(10)),
                  Wrap(
                    children: [
                      CommonText(
                        text: "Do you want to Delete the course",
                        fontSize: 14,
                      ),
                    ],
                  ),
                  SizedBox(height: Utils.getSize(10)),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(Utils.getSize(16.0)),
                          child: CommonButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            label: "No",
                            buttonColor: ConstantColors.black,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(Utils.getSize(16.0)),
                          child: CommonButton(
                            label: "Yes",
                            onPressed: () async {
                              await CourseModel().clearTableDataByID(
                                taskID.toString(),
                              );
                              await taskBloc.getTaskList(dbCall: true);
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
