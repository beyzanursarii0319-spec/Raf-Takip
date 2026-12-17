import 'package:rafproje/core/abstract/base_service.dart';
import 'package:rafproje/model/user_model.dart';

class UserService extends BaseService<UserModel> {
  @override
  String get collectionPath => 'users';

  @override
  UserModel fromMap(Map<String, dynamic> data, String docId) => UserModel.fromMap(data, docId);
  }