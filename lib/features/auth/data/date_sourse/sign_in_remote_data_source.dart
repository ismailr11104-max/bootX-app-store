import 'package:bootx_app/core/model/auth_response_model.dart';

abstract class SignInRemoteDataSource {
  Future<AuthResponseModel> sigIn({
    required String email,
    required String password,
  });
}
