class CategoryLiveModel {
  final String categoryId;
  final String categoryName;
  final int parentId;

  CategoryLiveModel({
    required this.categoryId,
    required this.categoryName,
    required this.parentId,
  });
  // ignore: prefer_final_parameters
  factory CategoryLiveModel.formjson(Map<String, dynamic> json) {
    return CategoryLiveModel(
      categoryId: json["category_id"] ?? "",
      categoryName: json["category_name"] ?? "",
      parentId: json["parent_id"] ?? 0,
    );
  }
}
