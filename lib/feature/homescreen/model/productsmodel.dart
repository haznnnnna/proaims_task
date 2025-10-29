// To parse this JSON data, do
//
//     final productsModel = productsModelFromJson(jsonString);

import 'dart:convert';

ProductsModel productsModelFromJson(String str) => ProductsModel.fromJson(json.decode(str));

String productsModelToJson(ProductsModel data) => json.encode(data.toJson());

class ProductsModel {
    bool? success;
    String? message;
    Data? data;

    ProductsModel({
        this.success,
        this.message,
        this.data,
    });

    factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    int? status;
    List<AllProductList>? allProductList;

    Data({
        this.status,
        this.allProductList,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"],
        allProductList: json["All_product_list"] == null ? [] : List<AllProductList>.from(json["All_product_list"]!.map((x) => AllProductList.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "All_product_list": allProductList == null ? [] : List<dynamic>.from(allProductList!.map((x) => x.toJson())),
    };
}

class AllProductList {
    int? id;
    int? branchId;
    int? categoryId;
    String? productName;
    String? productImage;
    String? description;
    String? karatage;
    String? materialColour;
    String? grossWeight;
    String? metal;
    String? brand;
    String? gender;
    String? occasion;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? stars;

    AllProductList({
        this.id,
        this.branchId,
        this.categoryId,
        this.productName,
        this.productImage,
        this.description,
        this.karatage,
        this.materialColour,
        this.grossWeight,
        this.metal,
        this.brand,
        this.gender,
        this.occasion,
        this.createdAt,
        this.updatedAt,
        this.stars,
    });

    factory AllProductList.fromJson(Map<String, dynamic> json) => AllProductList(
        id: json["id"],
        branchId: json["branchId"],
        categoryId: json["categoryId"],
        productName: json["product_name"],
        productImage: json["product_image"],
        description: json["description"],
        karatage: json["karatage"],
        materialColour: json["material_colour"],
        grossWeight: json["gross_weight"],
        metal: json["metal"],
        brand: json["brand"],
        gender: json["gender"],
        occasion: json["occasion"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        stars: json["stars"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "branchId": branchId,
        "categoryId": categoryId,
        "product_name": productName,
        "product_image": productImage,
        "description": description,
        "karatage": karatage,
        "material_colour": materialColour,
        "gross_weight": grossWeight,
        "metal": metal,
        "brand": brand,
        "gender": gender,
        "occasion": occasion,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "stars": stars,
    };
}
