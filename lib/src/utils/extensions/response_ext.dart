

import 'package:dio/dio.dart';

extension ResponseExt on Response{

  bool get isSuccessCode => statusCode == 200;
  bool get isCreatedCode => statusCode == 201;
  bool get isNoContentCode => statusCode == 204;
  bool get isBadRequestCode => statusCode == 400;
  bool get isUnauthorizedCode => statusCode == 401;
  bool get isForbiddenCode => statusCode == 403;
  bool get isNotFound => statusCode == 404;
}