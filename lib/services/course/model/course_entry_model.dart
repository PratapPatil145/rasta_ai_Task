import 'package:Rasta_AI/services/course/model/task_list_model.dart';

class CourseEntryModel {
  static final CourseEntryModel _singleton = CourseEntryModel._internal();

  CourseEntryModel._internal();

  factory CourseEntryModel() {
    return _singleton;
  }

  clear() {
    categoryList = [];
  }

  List<Result> categoryList = [];
}
