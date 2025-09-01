import 'package:hive/hive.dart';
import 'package:taskati_app/logic/models/task_model.dart';

class LocalHelper {
  static late Box _userbox;
  static late Box<TaskModel> _taskBox;

  static Box<TaskModel> get taskBox => _taskBox;
  static Box get userbox => _userbox;

  static String kname = 'name';
  static String kimage = 'image';

  static String kuserBox = 'user';
  static String ktaskbox = 'task';

  static String isupload = 'isupload';
  static String isdark = 'isdark';
  static init() async {
    Hive.registerAdapter<TaskModel>(TaskModelAdapter());
    await Hive.openBox(kuserBox);
    await Hive.openBox<TaskModel>(ktaskbox);
    _userbox = Hive.box(kuserBox);
    _taskBox = Hive.box<TaskModel>(ktaskbox);
  }

  static cachData(String key, dynamic value) {
    _userbox.put(key, value);
  }

  static getData(String key) {
    return _userbox.get(key);
  }

  static cachTask(String key, TaskModel task) {
    _taskBox.put(key, task);
  }

  static getTask(String key) {
    return _taskBox.get(key);
  }
}
