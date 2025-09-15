import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/models/compilers/compiler_model.dart';
import 'package:problem_solving_dashboard/models/compilers/simple_compile_request_model.dart';

class _Endpoints {
  String compile = "api/v1/compilers/compile";
  String simpleCompile = "api/v1/compilers/simple-compile";
  String getCompilers = "api/v1/compilers";
}

class CompilerApiService {
  final _Endpoints _endpoints = _Endpoints();

  Dio dio;
  CompilerApiService ({required this.dio});

  Future<String> simpleCompile (SimpleCompileRequestModel request) async {
    var response = await dio.post(_endpoints.simpleCompile,data: request.toJson());
    return response.toString();
  }

  Future<List<CompilerModel>> getCompilers () async {
    var response = await dio.get(_endpoints.getCompilers);
    List<CompilerModel> compilers = [];
    List<dynamic> data = response.data;

    for (var item in data) {
      compilers.add(CompilerModel.fromJson(item));
    }
    return compilers;
  }
}