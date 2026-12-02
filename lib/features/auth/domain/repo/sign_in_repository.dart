import 'package:bootx_app/core/entity/user_entity.dart';
import 'package:bootx_app/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class SignInRepository {
  Future<Either<Failure, UserEntity>> signIn({
    required String email,
    required String password,
  });
}
