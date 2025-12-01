import 'package:Rasta_AI/services/course/model/course_model.dart';
import 'package:flutter/material.dart';

import '../../../view/components/common_text.dart';
import '../../../view/utility/Utils.dart';
import '../../../view/utility/constant_color.dart';
import '../model/course_entry_model.dart';

class CategorySelectionBottomSheet extends StatefulWidget {
  final CourseModel model;

  const CategorySelectionBottomSheet({Key? key, required this.model}) : super(key: key);

  static Future<void> show(BuildContext context, {required CourseModel model}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return CategorySelectionBottomSheet(model: model);
      },
    );
  }

  @override
  _CategorySelectionBottomSheetState createState() => _CategorySelectionBottomSheetState();
}

class _CategorySelectionBottomSheetState extends State<CategorySelectionBottomSheet> {
  FixedExtentScrollController wheelController = FixedExtentScrollController(initialItem: 0);
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final categoryList = CourseEntryModel().categoryList;

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
          color: Colors.white,
        ),
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),

            Text("Course Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            Container(
              height: MediaQuery.of(context).size.height * 0.6,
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
                                  !Utils.checkString(widget.model.title.toString())
                                      ? CommonText(text: "Title :   ", fontWeight: FontWeight.bold)
                                      : SizedBox(),
                                  Expanded(
                                    child: CommonText(
                                      text: Utils.getBlankIfNull(widget.model.title.toString()),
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
                                  !Utils.checkString(widget.model.category.toString())
                                      ? CommonText(text: "category :   ", fontWeight: FontWeight.bold)
                                      : SizedBox(),
                                  Expanded(
                                    child: CommonText(
                                      text: Utils.getBlankIfNull(widget.model.category.toString()),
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
                                  !Utils.checkString(widget.model.score.toString())
                                      ? CommonText(text: "Score :   ", fontWeight: FontWeight.bold)
                                      : SizedBox(),
                                  Expanded(
                                    child: CommonText(
                                      text: Utils.getBlankIfNull(widget.model.score.toString()),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      maxLines: 2,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: Utils.getSize(04.0)),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  !Utils.checkString(widget.model.description.toString())
                                      ? CommonText(text: "Description :   ", fontWeight: FontWeight.bold)
                                      : SizedBox(),
                                  Expanded(
                                    child: CommonText(
                                      text: Utils.getBlankIfNull(widget.model.description.toString()),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      maxLines: 4,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: Utils.getSize(04.0)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
