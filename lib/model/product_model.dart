class ProductModel {
    ProductModel({
        required this.success,
        required this.data,
    });

    final bool? success;
    final List<Datum> data;

    ProductModel copyWith({
        bool? success,
        List<Datum>? data,
    }) {
        return ProductModel(
            success: success ?? this.success,
            data: data ?? this.data,
        );
    }

    factory ProductModel.fromJson(Map<String, dynamic> json){ 
        return ProductModel(
            success: json["success"],
            data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.map((x) => x.toJson()).toList(),
    };

}

class Datum {
    Datum({
        required this.id,
        required this.title,
        required this.description,
        required this.price,
        required this.discountPercent,
        required this.discountAmount,
        required this.discountedPrice,
        required this.image,
        required this.category,
        required this.isFeatured,
        required this.featuredOrder,
        required this.featuredImage,
    });

    final int? id;
    final String? title;
    final String? description;
    final int? price;
    final String? discountPercent;
    final int? discountAmount;
    final int? discountedPrice;
    final String? image;
    final String? category;
    final bool? isFeatured;
    final int? featuredOrder;
    final String? featuredImage;

    Datum copyWith({
        int? id,
        String? title,
        String? description,
        int? price,
        String? discountPercent,
        int? discountAmount,
        int? discountedPrice,
        String? image,
        String? category,
        bool? isFeatured,
        int? featuredOrder,
        String? featuredImage,
    }) {
        return Datum(
            id: id ?? this.id,
            title: title ?? this.title,
            description: description ?? this.description,
            price: price ?? this.price,
            discountPercent: discountPercent ?? this.discountPercent,
            discountAmount: discountAmount ?? this.discountAmount,
            discountedPrice: discountedPrice ?? this.discountedPrice,
            image: image ?? this.image,
            category: category ?? this.category,
            isFeatured: isFeatured ?? this.isFeatured,
            featuredOrder: featuredOrder ?? this.featuredOrder,
            featuredImage: featuredImage ?? this.featuredImage,
        );
    }

    factory Datum.fromJson(Map<String, dynamic> json){ 
        return Datum(
            id: json["id"],
            title: json["title"],
            description: json["description"],
            price: json["price"],
            discountPercent: json["discount_percent"],
            discountAmount: json["discount_amount"],
            discountedPrice: json["discounted_price"],
            image: json["image"],
            category: json["category"],
            isFeatured: json["is_featured"],
            featuredOrder: json["featured_order"],
            featuredImage: json["featured_image"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "price": price,
        "discount_percent": discountPercent,
        "discount_amount": discountAmount,
        "discounted_price": discountedPrice,
        "image": image,
        "category": category,
        "is_featured": isFeatured,
        "featured_order": featuredOrder,
        "featured_image": featuredImage,
    };

}
