class MovieCategoryModel {
  final String categoryid;
  final String categoryName;
  final int parentID;

  MovieCategoryModel({
    required this.categoryid,
    required this.categoryName,
    required this.parentID,
  });
  // ignore: prefer_final_parameters
  factory MovieCategoryModel.fromJson(Map<String, dynamic> jsonData) {
    return MovieCategoryModel(
      categoryid: jsonData["category_id"] ?? "",
      categoryName: jsonData["category_name"] ?? "",
      parentID: (jsonData["parent_id"] as num?)?.toInt() ?? 0,
    );
  }
}
