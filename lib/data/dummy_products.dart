import 'package:shopping_store/features/shop/models/product_model.dart'; // singular

class DummyProducts {
  static List<ProductModel> list = [
    ProductModel(
      pid: "p1",
      title: "Nike Air Max",
      price: 120.0,
      category: 1,
      vendor: 1,
      productStatus: "available",
      featured: true,
      pImages: ["assets/products/nike_airmax.png"],
      reviews: [],
      averageRating: 4.5,
    ),
    // ... more products
  ];
}
