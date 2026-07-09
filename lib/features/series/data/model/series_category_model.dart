class SeriesCategoryModel {
  final String categoryId;
  final String categoryName;
  final int parentId;

  SeriesCategoryModel({
    required this.categoryId,
    required this.categoryName,
    required this.parentId,
  });
  factory SeriesCategoryModel.fromjson(Map<String, dynamic> jsondata) {
    return SeriesCategoryModel(
      categoryId: jsondata["category_id"] ?? "",
      categoryName: jsondata["category_name"] ?? "",
      parentId: jsondata["parent_id"] != null
          ? double.parse(jsondata["parent_id"].toString()).toInt()
          : 0,
    );
  }
}
