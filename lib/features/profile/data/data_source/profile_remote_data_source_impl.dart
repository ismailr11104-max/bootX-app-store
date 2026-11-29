import 'package:bootx_app/core/model/user_model.dart';
import 'package:bootx_app/core/services/network/api_constance.dart';
import 'package:bootx_app/core/services/network/api_service.dart';

import 'profile_remote_data_source.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSourceImpl(this.apiService);

  @override
  Future<UserModel> getProfile() async {
    final response = await apiService.get(ApiConstance.authProfile);

    return UserModel.fromJson(response);
  }

  @override
  Future<UserModel> updateProfile({
    required String name,
    required String phone,
  }) async {
    final response = await apiService.put(
      ApiConstance.authProfile,
      body: {'name': name, 'phone': phone},
    );

    final userData = response['user'] as Map<String, dynamic>;

    return UserModel.fromJson(userData);
  }
}
