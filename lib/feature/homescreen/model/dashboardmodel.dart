// To parse this JSON data, do
//
//     final dashboardModel = dashboardModelFromJson(jsonString);

import 'dart:convert';

DashboardModel dashboardModelFromJson(String str) =>
    DashboardModel.fromJson(json.decode(str));

String dashboardModelToJson(DashboardModel data) => json.encode(data.toJson());

class DashboardModel {
  bool? success;
  String? message;
  DashboardData? data;

  DashboardModel({this.success, this.message, this.data});

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : DashboardData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class DashboardData {
  Versions? versions;
  List<DashboardImage>? bannerImage;
  List<DashboardImage>? schemeImage;
  BannerContent? bannerContent;
  SchemeDetails? schemeDetails;
  String? todayRate;
  String? gramPrevious;
  String? silverTodayRate;
  String? silverPrevious;

  DashboardData({
    this.versions,
    this.bannerImage,
    this.schemeImage,
    this.bannerContent,
    this.schemeDetails,
    this.todayRate,
    this.gramPrevious,
    this.silverTodayRate,
    this.silverPrevious,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
    versions: json["versions"] == null
        ? null
        : Versions.fromJson(json["versions"]),
    bannerImage: json["banner_image"] == null
        ? []
        : List<DashboardImage>.from(
            json["banner_image"].map((x) => DashboardImage.fromJson(x)),
          ),
    schemeImage: json["scheme_image"] == null
        ? []
        : List<DashboardImage>.from(
            json["scheme_image"].map((x) => DashboardImage.fromJson(x)),
          ),
    bannerContent: json["banner_content"] == null
        ? null
        : BannerContent.fromJson(json["banner_content"]),
    schemeDetails: json["scheme_details"] == null
        ? null
        : SchemeDetails.fromJson(json["scheme_details"]),
    // Support both snake_case and camelCase keys and coerce to String
    todayRate: (json["todayRate"] ?? json["today_rate"])?.toString(),
    gramPrevious: (json["gram_previous"])?.toString(),
    silverTodayRate: (json["silver_todayRate"] ?? json["silver_today_rate"])
        ?.toString(),
    silverPrevious: (json["silver_previous"])?.toString(),
  );

  Map<String, dynamic> toJson() => {
    "versions": versions?.toJson(),
    "banner_image": bannerImage == null
        ? []
        : List<dynamic>.from(bannerImage!.map((x) => x.toJson())),
    "scheme_image": schemeImage == null
        ? []
        : List<dynamic>.from(schemeImage!.map((x) => x.toJson())),
    "banner_content": bannerContent?.toJson(),
    "scheme_details": schemeDetails?.toJson(),
    // Preserve snake_case when serializing
    "today_rate": todayRate,
    "gram_previous": gramPrevious,
    "silver_today_rate": silverTodayRate,
    "silver_previous": silverPrevious,
  };
}

class BannerContent {
  int? id;
  int? branchId;
  String? bannerContent;
  String? schemeContent;
  String? status;
  String? createdAt;
  String? updatedAt;

  BannerContent({
    this.id,
    this.branchId,
    this.bannerContent,
    this.schemeContent,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BannerContent.fromJson(Map<String, dynamic> json) => BannerContent(
    id: json["id"],
    branchId: json["branchId"],
    bannerContent: json["banner_content"],
    schemeContent: json["scheme_content"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "branchId": branchId,
    "banner_content": bannerContent,
    "scheme_content": schemeContent,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class DashboardImage {
  int? id;
  int? branchId;
  String? bannerImage;
  int? imageType;
  String? status;
  String? createdAt;
  String? updatedAt;

  DashboardImage({
    this.id,
    this.branchId,
    this.bannerImage,
    this.imageType,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory DashboardImage.fromJson(Map<String, dynamic> json) => DashboardImage(
    id: json["id"],
    branchId: json["branchId"],
    // Accept both banner_image and scheme_image for robustness
    bannerImage: (json["banner_image"] ?? json["scheme_image"])?.toString(),
    imageType: json["image_type"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "branchId": branchId,
    "banner_image": bannerImage,
    "image_type": imageType,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class SchemeDetails {
  int? id;
  int? branchId;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;

  SchemeDetails({
    this.id,
    this.branchId,
    this.title,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory SchemeDetails.fromJson(Map<String, dynamic> json) => SchemeDetails(
    id: json["id"],
    branchId: json["branchId"],
    title: json["title"],
    description: json["description"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "branchId": branchId,
    "title": title,
    "description": description,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class Versions {
  int? android;
  int? ios;

  Versions({this.android, this.ios});

  factory Versions.fromJson(Map<String, dynamic> json) =>
      Versions(android: json["android"], ios: json["ios"]);

  Map<String, dynamic> toJson() => {"android": android, "ios": ios};
}
