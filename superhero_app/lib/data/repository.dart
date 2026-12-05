import 'dart:convert';

import 'package:superhero_app/data/model/superhero_img_response.dart';
import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository {
  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async {
    final response = await http.get(
      Uri.parse(
        "https://superheroapi.com/api/cff4acd5cf3f4488a5aa116fde45c7e6/search/$name",
      ),
    );
    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(
        decodedJson,
      );
      return superheroResponse;
    } else {
      return null;
    }
  }

  Future<SuperheroImgResponse?> fetchSuperheroImg(String id) async {
    final response = await http.get(
      Uri.parse(
        "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/id/$id.json",
      ),
    );
    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroImgResponse superheroResponse = SuperheroImgResponse.fromJson(
        decodedJson,
      );
      return superheroResponse;
    } else {
      return null;
    }
  }
}
