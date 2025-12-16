import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/data/dummy_data.dart';

final mealsProvider=Provider((ref){    //(Provider) is used because the data is not changing
  return dummyMeals;
});