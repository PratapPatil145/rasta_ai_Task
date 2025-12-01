import 'package:sqflite_sqlcipher/sqflite.dart';

import '../../../database/database_helper.dart';
import '../../../view/utility/Utils.dart';

class TaskListModel {
  List<Result>? result;

  TaskListModel({this.result});

  TaskListModel.fromJson(Map<String, dynamic> json) {
    if (json['result'] != null) {
      result = <Result>[];
      json['result'].forEach((v) {
        result!.add(new Result.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.result != null) {
      data['result'] = this.result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Result {
  dynamic androidID, userId, id, title, completed;

  Result({this.androidID, this.userId, this.id, this.title, this.completed});

  Result.fromJson(Map<String, dynamic> json) {
    androidID = json['androidID'] ?? '';
    userId = json['userId'] ?? "";
    id = json['id'] ?? '';
    title = json['title'] ?? "";
    completed = json['completed'] ?? '';
  }
  Result.fromMap(Map<String, dynamic> map) {
    androidID = map['androidID'] ?? '';
    userId = map['userId'] ?? "";
    id = map['id'] ?? '';
    title = map['title'] ?? "";
    completed = map['completed'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['id'] = this.id;
    data['title'] = this.title;
    data['completed'] = this.completed;
    return data;
  }

  Map<String, dynamic> toMap() {
    return {
      // "androidID": androidID,
      "userId": Utils.getBlankIfNull(userId.toString()),
      "id": Utils.getBlankIfNull(id.toString()),
      "title": Utils.getBlankIfNull(title.toString()),
      "completed": Utils.getBlankIfNull(completed.toString()),
    };
  }

  Future<int> save() async {
    try {
      Database db = await DatabaseHelper().db;
      return await db.insert('CategoryMaster', toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      return -1;
    }
  }

  Future clearTableData() async {
    try {
      Database db = await DatabaseHelper().db;
      return await db.rawDelete("DELETE FROM CategoryMaster");
    } catch (e) {
      return -1;
    }
  }

  Future<List<Result>> selectAllData() async {
    List<Result> list = [];
    try {
      Database db = await DatabaseHelper().db;
      List<Map<String, dynamic>> result = await db.query('CategoryMaster');
      list = result.map((map) => Result.fromMap(map)).toList();

      return list;
    } catch (e) {
      return list = [];
    }
  }
}
