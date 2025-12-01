import 'package:Rasta_AI/services/course/model/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../view/components/common_button.dart';
import '../../../view/components/common_text.dart';
import '../../../view/components/common_textfield.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/constant_color.dart';
import '../../../view/utility/dynamic_view.dart';
import '../bloc/course_bloc.dart';
import '../model/course_entry_model.dart';
import '../model/task_list_model.dart';

class CourseFormPage extends StatefulWidget {
  CourseModel? model;
  bool update = false;

  CourseFormPage({this.model, required this.update, super.key});

  @override
  State<CourseFormPage> createState() => _CourseFormPageState();
}

class _CourseFormPageState extends State<CourseFormPage> {
  final _formKey = GlobalKey<FormState>();
  String? title;
  String? description;
  DateTime? dueDate;
  String? priority;
  String? status;
  String? assignedUser;

  TextEditingController titleCon = TextEditingController(),
      descriptionCon = TextEditingController(),
      categoryCon = TextEditingController(),
      noOfLessionsCon = TextEditingController();

  @override
  void initState() {
    super.initState();

    titleCon.text = Utils.getBlankIfNull(widget.model?.title.toString() ?? "");
    descriptionCon.text = Utils.getBlankIfNull(
      widget.model?.description.toString() ?? "",
    );
    categoryCon.text = Utils.getBlankIfNull(
      widget.model?.category.toString() ?? "",
    );
    noOfLessionsCon.text = Utils.getBlankIfNull(
      widget.model?.numberOfLessons.toString() ?? "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CommonText(
          text: " Add Course Form",
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        backgroundColor: Colors.blue.shade100,
      ),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Colors.blue.shade100, Colors.yellow.shade300],
            ),
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                SizedBox(height: 20),

                CommonTextField(
                  isValidate: false,
                  headerLabel: "Title",
                  hintText: "Enter Title",
                  con: titleCon,
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Title required' : null,
                  onChanged: (value) => titleCon.text = value,
                ),
                SizedBox(height: 20),
                CommonTextField(
                  headerLabel: "Description",
                  isValidate: false,
                  hintText: "Description",
                  con: descriptionCon,
                  maxLine: 3,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Description required'
                      : null,
                  onChanged: (value) => description = value,
                ),
                SizedBox(height: 20),

                CommonText(text: "Category"),
                SizedBox(height: 4),

                CommonTextField(
                  readOnly: true,
                  isValidate: false,
                  maxLine: 2,
                  hintText: "ADD Category",
                  con: categoryCon,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Category required'
                      : null,
                  onTap: () {
                    categorySelectionBottomSheet(context, con: categoryCon);
                  },
                ),
                SizedBox(height: 20),
                CommonText(text: "Number of lessons"),
                SizedBox(height: 4),
                CommonTextField(
                  readOnly: false,
                  isValidate: false,
                  maxLine: 1,
                  keyBoardType: TextInputType.number,
                  hintText: "ADD number of lessons",
                  con: noOfLessionsCon,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) => value == null || value.isEmpty
                      ? 'number of lessions required'
                      : null,
                ),
                SizedBox(height: 20),

                SizedBox(height: 30),
                CommonButton(
                  label: widget.update == false
                      ? 'Add Course'
                      : 'Update Course',
                  onPressed: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      _formKey.currentState!.save();
                      DynamicView.showProgress(
                        "Loading please wait..",
                        context,
                      );
                      CourseModel courseModel = CourseModel();
                      courseModel.category = categoryCon.text;
                      courseModel.title = titleCon.text;
                      courseModel.description = descriptionCon.text;
                      courseModel.numberOfLessons = noOfLessionsCon.text
                          .toString();
                      courseModel.score =
                          titleCon.text.length *
                          int.parse(noOfLessionsCon.text);
                      widget.update
                          ? await courseModel.updateCourse(
                              widget.model?.androidID.toString() ?? "",
                            )
                          : await courseModel.save();
                      DynamicView.dismissProgress();
                      await courseModel.selectAllData();
                      await TaskBloc().getTaskList(dbCall: true);
                      Navigator.pop(context);
                    }
                  },
                ),

                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  late FixedExtentScrollController _activityController =
      FixedExtentScrollController();
  int activitySelectionIndex = 0;

  void categorySelectionBottomSheet(
    BuildContext context, {
    int? index,
    TextEditingController? con,
  }) {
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
                    color: ConstantColors.white,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(Utils.getSize(24.0)),
                        child: Column(
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: Utils.getSize(24)),
                            CommonText(
                              text: "Select Category",
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(height: Utils.getSize(24)),
                            Center(
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.20,
                                child:
                                    CourseEntryModel().categoryList.isNotEmpty
                                    ? ListWheelScrollView.useDelegate(
                                        controller: _activityController,
                                        itemExtent: 40,
                                        onSelectedItemChanged: (index) {
                                          setState(() {
                                            activitySelectionIndex = index;
                                          });
                                        },
                                        physics:
                                            const FixedExtentScrollPhysics(),
                                        childDelegate: ListWheelChildBuilderDelegate(
                                          builder: (context, index) {
                                            // if ( activityEntryModel.activityTemplateList?.isEmpty??false)
                                            //   return null;
                                            return Center(
                                              child: Container(
                                                alignment: Alignment.center,
                                                decoration:
                                                    activitySelectionIndex ==
                                                        index
                                                    ? BoxDecoration(
                                                        border: Border(
                                                          top: BorderSide(
                                                            color:
                                                                ConstantColors
                                                                    .grey,
                                                            width: 1,
                                                          ),
                                                          bottom: BorderSide(
                                                            color:
                                                                ConstantColors
                                                                    .grey,
                                                            width: 1,
                                                          ),
                                                        ),
                                                      )
                                                    : null,
                                                child: CommonText(
                                                  textAlign: TextAlign.center,
                                                  text: Utils.getBlankIfNull(
                                                    CourseEntryModel()
                                                            .categoryList?[index]
                                                            .title ??
                                                        "",
                                                  ),
                                                  fontWeight:
                                                      activitySelectionIndex ==
                                                          index
                                                      ? FontWeight.w700
                                                      : FontWeight.w500,
                                                  color:
                                                      activitySelectionIndex ==
                                                          index
                                                      ? ConstantColors
                                                            .textColorDark
                                                      : ConstantColors
                                                            .textColordarkNew,
                                                ),
                                              ),
                                            );
                                          },
                                          childCount: CourseEntryModel()
                                              .categoryList
                                              .length,
                                        ),
                                      )
                                    : Center(
                                        child: CommonText(
                                          text: "No Category Found",
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                            SizedBox(height: Utils.getSize(24)),
                            if (CourseEntryModel().categoryList.isNotEmpty)
                              Container(
                                width: double.infinity,
                                child: CommonButton(
                                  label: "Save",

                                  onPressed: () {
                                    categoryCon.text =
                                        CourseEntryModel()
                                            .categoryList[activitySelectionIndex]
                                            .title ??
                                        "";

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
}
