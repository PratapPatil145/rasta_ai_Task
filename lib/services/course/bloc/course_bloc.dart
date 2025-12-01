import 'package:Rasta_AI/main.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:rxdart/rxdart.dart';

import '../../../api/dio_client.dart';
import '../../../view/utility/constants.dart';
import '../../../view/utility/utils.dart';
import '../model/course_entry_model.dart';
import '../model/course_model.dart';
import '../model/task_list_model.dart';

class TaskBloc {
  final BehaviorSubject<List<CourseModel>> mainListBS =
      BehaviorSubject<List<CourseModel>>();
  List<CourseModel> mainList = [];
  List<CourseModel> filterList = [];
  getTaskList({
    required bool dbCall,
    BuildContext? context,
    String? searchText,
  }) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    if (dbCall) {
      filterList = [];
      try {
        List<CourseModel>? mainList = await CourseModel().selectAllData();
        filterList = mainList;
      } catch (e) {
        Utils.showLog("Error in response API", e.toString());
        TaskListModel();
      }
    }
    List<CourseModel> tempList = [];
    if (!Utils.checkString(searchText ?? "")) {
      filterList.forEach((model) {
        if (!(!Utils.checkString(searchText ?? "") &&
            !(model.title.toString().toLowerCase().contains(
                  searchText ?? "".toLowerCase(),
                ) ||
                model.category.toString().toLowerCase().contains(
                  (searchText ?? "").toLowerCase(),
                )))) {
          tempList.add(model);
        }
      });
    } else {
      tempList = filterList;
    }

    mainListBS.sink.add(tempList);
  }

  deleteTask({required taskID}) async {
    try {
      await CourseModel().clearTableDataByID(taskID);
    } catch (e) {
      Utils.showToast("Something Went Wrong.");

      TaskListModel();
    }
  }

  updateTask({
    required String title,
    required String disc,
    String? dueDate,
    String? priority,
    String? status,
    String? assignTask,
  }) async {
    try {
      Map<String, dynamic> body = {
        "title": title,
        "description": disc,
        "dueDate": dueDate,
        "priority": Utils.getBlankIfNull(priority.toString()),
        "status": Utils.getBlankIfNull(status.toString()),
        "assignedTask": Utils.getBlankIfNull(assignTask.toString()),
      };
      if (await Utils.isNetWorkConnected()) {
        final response = await DioClient(Dio()).put(
          Endpoints.taskUrl,
          data: body,
          options: Options(headers: {'Accept': 'application/json'}),
        );

        if (response.statusCode == 200) {
          Utils.showToast("Task Updated Successfully ..");
        } else {
          Utils.showToast("Something Went Wrong.");
        }
      } else {
        Utils.showToast("No Internet Connection");
        TaskListModel();
      }
    } catch (e) {
      Utils.showToast("Something Went Wrong.");

      TaskListModel();
    }
  }

  creteTask({
    required String title,
    required String disc,
    String? dueDate,
    String? priority,
    String? status,
    String? assignTask,
  }) async {
    try {
      Map<String, dynamic> body = {
        "title": title,
        "description": disc,
        "dueDate": dueDate,
        "priority": Utils.getBlankIfNull(priority.toString()),
        "status": Utils.getBlankIfNull(status.toString()),
        "assignedTask": Utils.getBlankIfNull(assignTask.toString()),
      };
      if (await Utils.isNetWorkConnected()) {
        final response = await DioClient(Dio()).post(
          Endpoints.taskUrl,
          data: body,
          options: Options(headers: {'Accept': 'application/json'}),
        );

        if (response.statusCode == 200) {
          Utils.showToast("Task Created Successfully ..");
        } else {
          Utils.showToast("Something Went Wrong.");
        }
      } else {
        Utils.showToast("No Internet Connection");
        TaskListModel();
      }
    } catch (e) {
      Utils.showToast("Something Went Wrong.");

      TaskListModel();
    }
  }

  getCategoryList({BuildContext? context}) async {
    try {
      if (await Utils.isNetWorkConnected()) {
        final response = await DioClient(Dio()).get(
          "https://jsonplaceholder.typicode.com/todos",
          options: Options(headers: {'Accept': 'application/json'}),
        );

        if (response != null) {
          Result taskListModel = Result();
          CourseEntryModel courseEntryModel = CourseEntryModel();
          Map<String, dynamic> map = {"result": response.data};
          TaskListModel model = TaskListModel.fromJson(map);
          List<Result>? mainList = model.result;
          if (mainList?.isNotEmpty ?? false) {
            await taskListModel.clearTableData();
            for (var category in mainList!) {
              taskListModel = category;
              int x = await taskListModel.save();
            }
            courseEntryModel.categoryList = mainList;
            await taskListModel.selectAllData();
          }
        } else {
          TaskListModel();
        }
      } else {
        Utils.showToast("No Internet Connection");
        TaskListModel();
      }
    } catch (e) {
      Utils.showLog("Error in response API", e.toString());
      TaskListModel();
    }
  }
}
