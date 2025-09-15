import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/models/tags/tag_model.dart';

class _Endpoints {
  String getAllTags = "api/v1/tags";
  String addNewTag = "api/v1/tags";
  String updateTag = "api/v1/tags";

  String deleteTag(int tagID) => "api/v1/tags/$tagID";
}

class TagApiService {
  final endpoints = _Endpoints();

  Dio dio;

  TagApiService({required this.dio});

  Future<List<TagModel>> getAllTags() async {


    List<TagModel> tags = [];
    final response = await dio.get(endpoints.getAllTags);
    List<dynamic> data = response.data;

    for (var item in data) {
      tags.add(TagModel.fromJson(item));
    }
    return tags;
  }

  Future<void> deleteTag(int tagID) async {
    await dio.delete(endpoints.deleteTag(tagID));
  }

  Future<int> addNewTag(String tagName) async {
    final response = await dio.post(
      endpoints.addNewTag,
      data: {'name': tagName},
    );

    return int.parse(response.data.toString());
  }

  Future<void> updateTag(TagModel tag) async {
    await dio.put(
      endpoints.updateTag,
      data: {'tagID': tag.tagID, 'name': tag.name},
    );
  }
}
