import 'package:shopping_store/features/shop/models/banner_models.dart';
import 'package:shopping_store/features/shop/models/category_model.dart';

import '../utils/constants/image_strings.dart';
import '../routes/routes.dart';

class HkDummyData {

  /// List of all Banners
 

  /// List of all Categories
  static final List<CategoryModel> categories = [
    CategoryModel(id: 1,cid: 'c1', title: 'Sports', image: HkImages.sportIcon, ),
    CategoryModel(id: 2,cid: 'c2', title: 'Electronics', image: HkImages.electronicsIcon,),
    CategoryModel(id: 3, cid: 'c3',title: 'Clothes', image: HkImages.clothIcon, ),
    CategoryModel(id: 4,cid: 'c4', title: 'Animals', image: HkImages.animalIcon,),
    CategoryModel(id: 5, cid: 'c5',title: 'Furniture', image: HkImages.furnitureIcon,),
    CategoryModel(id: 6,cid: 'c6', title: 'Shoes', image: HkImages.shoeIcon,),
    CategoryModel(id: 7, cid: 'c7',title: 'Cosmetics', image: HkImages.cosmeticsIcon, ),
    CategoryModel(id: 14,cid: 'c8', title: 'Jewelery', image: HkImages.jeweleryIcon,),

    /// Sub-Categories
    CategoryModel(id: 8,
    cid: 'c8',
        title: 'Sport Shoes',
        image: HkImages.sportIcon,
      ),
    CategoryModel(id: 9,
    cid: 'c9',
        title: 'Track suits',
        image: HkImages.shoeIcon,
        ),
    CategoryModel(id:10,
     cid: 'c10',
        title: 'Sports Equipments',
        image: HkImages.shoeIcon,
        ),

    /// Furniture
    CategoryModel(id: 11,
     cid: 'c11',
        title: 'Bedroom furniture',
        image: HkImages.furnitureIcon,
       ),
    CategoryModel(id: 12, cid: 'c12',
        title: 'Kitchen furniture',
        image: HkImages.furnitureIcon,
       ), 
    CategoryModel(id: 13,
     cid: 'c14',
        title: 'Office furniture',
        image: HkImages.furnitureIcon,
        ),

    /// Electronics
    CategoryModel(id: 14,
     cid: 'c15',
        title: 'Laptop',
        image: HkImages.electronicsIcon,
       ),
    CategoryModel(id: 15,
     cid: 'c15',
        title: 'Mobile',
        image: HkImages.electronicsIcon,
       ),
    CategoryModel(id: 16,
     cid: 'c16',
        title: 'Shirts',
        image: HkImages.clothIcon,
        ),
  ];


}

