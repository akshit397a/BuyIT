import 'package:ecommerce_fixed/data/repositories/categories/category_repository.dart';
import 'package:ecommerce_fixed/utils/popups/loaders.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  final _categoryRespository = Get.put(CategoryRepository());


  // -- Load category data
  Future<void> fetchCategories() async {
    try {
      // Show loader while loading categories

      // Fetch categories from data source (Firestore, API, etc.)

      // Update the categories list

      // Filter featured categories
    } catch (e) {
      AppLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      // Remove Loader
    }
  }

  // -- Load selected category data

  // Get Category or Sub-Category Products.
}
