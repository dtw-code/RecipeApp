import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/category_grid_item.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key,required this.availableMeals});
  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> with SingleTickerProviderStateMixin {   // SingleTickerProviderStateMixin class is used from flutter animation system
  late AnimationController _animationcontroller;

  @override
  void initState() {
    super.initState();
    _animationcontroller=AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 300),
        lowerBound: 0,
        upperBound: 1,
    );
    _animationcontroller.forward();   //to start the animation. The value can be 'repeat' or 'stop' etc, depending on the requirement
  }

  @override
  void dispose() {   //to prevent memory overflow etc
    _animationcontroller.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context,Category category){

     final filteredMeals=widget.availableMeals.where(     //availble meals is the list of meals after applyign the filters from sidebars
            (meal) => meal.categories.contains(category.id)).toList();    //this filters and returns a list of meals that only contain the selected category ids


    Navigator.of(context).push(    //tells flutter to push a new screen on top of current screen
      MaterialPageRoute(builder: (ctx)=>MealScreen(title: category.title, meals:filteredMeals))       //materialpageroute helps with transition between pages,back button behavior and puts the next element in  proper route object
    );
  }

  @override
  Widget build(BuildContext context) {
    return  AnimatedBuilder(   //AnimatedBuilder will only rebuild the result of builder, it will ignore the child therefore increases the performance
      animation: _animationcontroller,

      child:GridView( //arrange widgets in grids(rows & columns)
        padding:const EdgeInsets.fromLTRB(16,10,16,10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, //no. of columns is fixed
          childAspectRatio: 3 / 2, //width is 1.5 times the height
          crossAxisSpacing: 20, //horizontal spacing
          mainAxisSpacing: 20, //vertical spacing
        ),

        children: [
          for(final category in availableCategories)    //to use the array availableCategories we imported the file /data/dummmy_data
            CategoryGridItem(category: category, onSelectCategory: (){ _selectCategory(context,category);}  ,)   //to use CategoryGridItem widegt we imported /widget/category_grid_item

        ],
      ),

        builder: (context,child)=> Padding(padding: EdgeInsets.only(top:100-100*(_animationcontroller.value)),child:child))  ; //1._animationcontroller.value changes from lowerBound to upperbound, here from 0 to1   2)Only padding is rebuild to give the animation effect



      // SlideTransition(position: Tween(     Alternate way of doing the animation
      //   begin: Offset(0, 0.3),
      //   end: Offset(0, 0),
      // ).animate(CurvedAnimation(
      //   parent: _animationcontroller,
      //   curve: Curves.easeInOut,
      // )),
      //   child: child,
      // ));
  }
}