import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/recipe.dart';
import 'package:meals/styles/textstyle.dart';
import 'package:meals/widgets/meal_item.dart';
class MealScreen extends StatelessWidget{
  const MealScreen({this.title,required this.meals,super.key});  //each screen has a title and a list of meals associated which needs to be called during calling of function
final String? title;                     // ? implies that the variable can be null
final List<Meal> meals;

    //used for adding/removing favourites in tabs screen

  @override
  Widget build(BuildContext context){

    void _selectRecipe(BuildContext context,Meal meal){

      Navigator.of(context).push(    //tells flutter to push a new screen on top of current screen
          MaterialPageRoute(builder: (ctx)=>Recipe(meal:meal))       //materialpageroute helps with transition between pages,back button behavior and puts the next element in  proper route object
      );
    }


    Widget content=ListView.builder(
        itemCount: meals.length,
        itemBuilder:(ctx,index){
          final meal = meals[index];
         return MealItem(meal: meals[index],selectedRecipe: (m)=>_selectRecipe(context,m));
        }
    );

    if(meals.isEmpty) {
      content = Center(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('No meals found',style: headlineLargeOnBg(context)),
                SizedBox(height: 16),
                Icon(Icons.error),
                SizedBox(height: 16),
                Text('Try selecting a different category...', style: bodyLargeOnBg(context)),

              ]
          )
      );

    }
    if(title==null){
      return content;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title!)  //! is used because we are sure that title is not null

      ),
      body:content

    );
  }

}