import 'package:flutter/cupertino.dart';
import 'package:meals/models/category.dart';
import 'package:flutter/material.dart';

class CategoryGridItem extends StatelessWidget{
  const CategoryGridItem({super.key,required this.category,required this.onSelectCategory});
  final Category category;  //to use the category data type we are importing it from models

  final void Function() onSelectCategory;    //used to navigate to individual meal screen....since it does not require any paramater (context) we are passing it as a new function with zero paramters in the for loop of /screens/categories

  @override
  Widget build(BuildContext context) {

    return InkWell(   //inkwell makes the widget tappable as well as visual feedback
      onTap:onSelectCategory,
      splashColor: Theme.of(context).primaryColor,   //change of color during the splash effect
      borderRadius: BorderRadius.circular(16),   //shapes only during the splash effect
      child: Container(
        padding:EdgeInsets.all(16),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors:[
              category.color.withOpacity(0.5),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
          ),
      
      
        child:Text(category.title,style: Theme.of(context).textTheme.titleLarge!.copyWith(
          color: Theme.of(context).colorScheme.onBackground,   //copies the theme of the text except the color
        ),
        )
      ),
    );

  }
}