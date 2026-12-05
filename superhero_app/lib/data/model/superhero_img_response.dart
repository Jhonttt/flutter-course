class SuperheroImgResponse {
  final String url;

  new({required this.url});

  factory SuperheroImgResponse.fromJson(Map<String, dynamic> json) {
    return SuperheroImgResponse(url: json["images"]["md"]);
  }
}
