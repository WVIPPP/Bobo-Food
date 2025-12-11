
class FastFoodModel {
    List<FastFood> fastFoods;

    FastFoodModel({
        required this.fastFoods,
    });

    factory FastFoodModel.fromJson(Map<String, dynamic> json) => FastFoodModel(
        fastFoods: List<FastFood>.from(json["FastFoods"].map((x) => FastFood.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "FastFoods": List<dynamic>.from(fastFoods.map((x) => x.toJson())),
    };
}

class FastFood {
    String brand;
    String name;
    String image;
    int price;
    int calories;
    double rating;
    String description;

    FastFood({
        required this.brand,
        required this.name,
        required this.image,
        required this.price,
        required this.calories,
        required this.rating,
        required this.description,
    });

    factory FastFood.fromJson(Map<String, dynamic> json) => FastFood(
        brand: json["brand"],
        name: json["name"],
        image: json["image"],
        price: json["price"],
        calories: json["calories"],
        rating: json["rating"]?.toDouble(),
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "brand": brand,
        "name": name,
        "image": image,
        "price": price,
        "calories": calories,
        "rating": rating,
        "description": description,
    };
}
