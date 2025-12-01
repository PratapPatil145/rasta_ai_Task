import 'dart:async';

import 'package:Rasta_AI/database/db_create_queries.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart';

import 'package:sqflite_sqlcipher/sqflite.dart';

import '../view/utility/utils.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper _singleton = DatabaseHelper._();

  factory DatabaseHelper() => _singleton;

  static Database? _database;

  Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  set db1(Database? value) => _database = value;

  String myDBName = "";

  initDB({String? temp}) async {
    Utils.showLog("Init Database_!", "Init Database (temp = $temp) called!");

    var name = "RastaAI Task";
    myDBName = "pratap_patil.db";

    Utils.showLog("Init Database_!", "Init Database : Database Name = $myDBName");

    String mDbPath = await getDatabasesPath();

    final path = join(mDbPath, myDBName);
    Utils.showLog("Init Database_!", "Database Path = $path");

    return await openDatabase(
      path,
      version: 1,
      onOpen: (db) {},

      password: kReleaseMode ? "ReleasePassword" : "DebugPassword",
      onCreate: onCreate,
      onUpgrade: onUpgrade,
    );
  }

  onCreate(Database db, int version) async {
    Utils.showLog("Init Database_!", "Database onCreate with version : $version");
    await executeDBQuery(db);
  }

  onUpgrade(Database db, int oldVersion, int newVersion) async {
    Utils.showLog("Init Database_!", "Database onUpgrade with old version = $oldVersion , new version = $newVersion");
  }

  executeDBQuery(Database db) async {
    DBCreateQueries dbCreateQueries = DBCreateQueries();
    try {
      await Future.wait([db.execute(dbCreateQueries.categoryMaster)]);
    } catch (e) {
      Utils.showLog("log", e);
    }
    try {
      await Future.wait([db.execute(dbCreateQueries.courseList)]);
    } catch (e) {
      Utils.showLog("log", e);
    }
  }
}
