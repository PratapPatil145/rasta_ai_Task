import 'package:sqflite_sqlcipher/sqflite.dart';

import '../../../database/database_helper.dart';
import '../../../view/utility/utils.dart';

class CourseModel {
  dynamic androidID, title, description, category, numberOfLessons, score, deleteStatus;

  CourseModel({
    this.androidID,
    this.title,
    this.description,
    this.category,
    this.numberOfLessons,
    this.score,
    this.deleteStatus,
  });

  CourseModel.fromJson(Map<String, dynamic> json) {
    androidID = json['androidID'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    numberOfLessons = json['number_of_lessons'];
    score = json['score'];
    deleteStatus = json['delete_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['androidID'] = this.androidID;
    data['title'] = this.title;
    data['description'] = this.description;
    data['category'] = this.category;
    data['number_of_lessons'] = this.numberOfLessons;
    data['score'] = this.score;
    data['delete_status'] = this.deleteStatus;
    return data;
  }

  Map<String, dynamic> toMap() {
    return {
      // "androidID": androidID,
      "title": Utils.getBlankIfNull(title.toString()),
      "description": Utils.getBlankIfNull(description.toString()),
      "category": Utils.getBlankIfNull(category.toString()),
      "number_of_lessons": Utils.getBlankIfNull(numberOfLessons.toString()),
      "score": Utils.getBlankIfNull(score.toString()),
      "delete_status": false,
    };
  }

  Future<int> save() async {
    try {
      Database db = await DatabaseHelper().db;
      return await db.insert('Courses', toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      return -1;
    }
  }

  Future<int> updateCourse(String androidID) async {
    try {
      Database db = await DatabaseHelper().db;
      return await db.update('Courses', toMap(), where: 'androidID = ?', whereArgs: [androidID]);
    } catch (e) {
      return -1;
    }
  }

  Future clearTableData() async {
    try {
      Database yd = await DatabaseHelper().db;
      await yd.delete('Courses');
    } catch (e) {
      return -1;
    }
  }

  Future clearTableDataByID(String androidID) async {
    try {
      Database db = await DatabaseHelper().db;
      return await db.rawDelete("DELETE FROM Courses where androidID=$androidID");
    } catch (e) {
      return -1;
    }
  }

  Future<List<CourseModel>> selectAllData() async {
    List<CourseModel> list = [];
    try {
      Database db = await DatabaseHelper().db;
      List<Map<String, dynamic>> result = await db.query('Courses');
      list = result.map((map) => CourseModel.fromJson(map)).toList();

      return list;
    } catch (e) {
      return list = [];
    }
  }
}
