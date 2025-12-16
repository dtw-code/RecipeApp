import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/providers/meals_provider.dart';

enum Filter{
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}
class FiltersNotifier extends StateNotifier<Map<Filter,bool>> {
  FiltersNotifier() :super({
    Filter.glutenFree: false,
    Filter.lactoseFree: false,
    Filter.vegetarian: false,
    Filter.vegan: false,
  });
  void setFilters(Map<Filter,bool> chosenFilters){
    state=chosenFilters;
  }
  void setFilter(Filter filter,bool isActive){
    state={
      ...state,
      filter:isActive    //the filter is getting overriden with the new value
    };
    }
  }
final FilterProvider=StateNotifierProvider<FiltersNotifier,Map<Filter,bool>>((ref){
  return FiltersNotifier();
});





//different provider for filtering the meals logic, whenever this provider is called it returns the filtered meals
//this provider does not hold a state, it just computes values on the fly
final filteredMealsProvider=Provider((ref) {
  final meals=ref.watch(mealsProvider);
  final _selectedFilters=ref.watch(FilterProvider);
    return meals.where(
            (meal){
          if(_selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree){
            return false;
          }
          if(_selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree){
            return false;
          }
          if(_selectedFilters[Filter.vegetarian]! && !meal.isVegetarian){
            return false;
          }
          if(_selectedFilters[Filter.vegan]! && !meal.isVegan){
            return false;
          }
          return true;

        }).toList();   //to return it as iterable
});
  
