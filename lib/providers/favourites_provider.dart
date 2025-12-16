import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/models/meal.dart';

//this type of provider is used when there is some manipulation with the data, i.e the data remains dynamic

class FavouriteMealsNotifier extends StateNotifier<List<Meal>> {
  FavouriteMealsNotifier() :super([]); //constructor which decalres initial favouriteList as an empty list


  bool toggleMealFavouriteStatus(Meal meal) {
    //in Providers we can only reassign value but not push or pop from a list. we can use .where() but cant use .add() or .remove()
    final mealIsFavourite = state.contains(meal);
    if (mealIsFavourite) {
      state = state.where((m) => m.id != meal.id).toList();
      return true;
    } else {
      state = [...state, meal];
      return false;
    }
  }
}


final favouriteMealsProvider=StateNotifierProvider<FavouriteMealsNotifier,List<Meal>>((ref){
  return FavouriteMealsNotifier();
});