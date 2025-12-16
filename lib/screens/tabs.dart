import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import 'package:meals/screens/categories.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/widgets/main_drawer.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/providers/meals_provider.dart';
import 'package:meals/providers/favourites_provider.dart';
import 'package:meals/providers/filters_provider.dart';




const kInitialFilters= {     //k is a naming convention for global variables
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabScreen extends ConsumerStatefulWidget{    // Convert StatefulWidget->ConsumerStatefulWidget inorder to use provider
  const TabScreen({super.key});

  @override
  ConsumerState<TabScreen> createState() {       // Convert State->ConsumerState inorder to use provider
    return _TabScreenState();
  }
}

class _TabScreenState extends ConsumerState<TabScreen> {     // Convert StateLessWidget->ConsumerWidget inorder to use provider
  int _selectedPageIndex=0;    //PART USED FOR BOTTOM NVBAR FEATURE
void _selectPage(int index){
    setState(() {
      _selectedPageIndex=index;
    });
}



void _showInfoMessage(String message) {    //scaffol messenger is used to show popup on downside when favourites is added or removed
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          duration: Duration(seconds: 2),
          content: Text(message))   //default duration is set to 4s...you can change duration of popup from here
    );
}

void _setScreen(String identifier) async{    //this works inside the top sidebar to naviagte to filterscreen or pop the screen
  Navigator.of(context).pop();
  if(identifier=='filters'){
     await Navigator.of(context).push<Map<Filter,bool>>(MaterialPageRoute(builder: (ctx)=>FilterScreen()));   //returns data type of type Filter(enum) and boolean
  }else{
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=>TabScreen()));
  }


}






  @override
  Widget build(BuildContext context) {

  final availableMeals=ref.watch(filteredMealsProvider);   //it gets the list of filtered meals from a provider present inside the filters_provider

  Widget activepage=CategoriesScreen(availableMeals: availableMeals);
  var activePageTitle='Categories';
  if(_selectedPageIndex==1){
    final _favoriteMeals=ref.watch(favouriteMealsProvider);
    activePageTitle='Your Favorites';
    activepage=MealScreen(meals: _favoriteMeals);
  }

    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      drawer:MainDrawer(onSelectScreen: _setScreen),   //part used for side drawer (built in feature in flutter for side drawers)
      body:activepage,    //shows the active page
      bottomNavigationBar:BottomNavigationBar(       //bottom navigation tab feature is inbuilt in flutter
        onTap: _selectPage,    //the index is automatically passed to the function
        currentIndex: _selectedPageIndex,    //this helps highlight the icon when toggling
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.category),label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.star),label: 'Favorites'),
       ]
      )
    );
  }
}