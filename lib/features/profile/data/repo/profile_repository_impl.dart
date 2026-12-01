import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:bootx_app/core/error/failures.dart';
import 'package:bootx_app/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:bootx_app/features/profile/domain/repo/profile_repository.dart';
import 'package:dartz/dartz.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> getProfile() async {
    try {
      final user = await remoteDataSource.getProfile();
      return Right(user as UserEntity);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      final user = await remoteDataSource.updateProfile(
        name: name,
        phone: phone,
      );
      return Right(user as UserEntity);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
