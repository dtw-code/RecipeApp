import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meals/models/meal.dart';
import 'package:flutter/material.dart';
import 'package:meals/styles/textstyle.dart';
import 'package:meals/providers/favourites_provider.dart';
import 'package:meals/providers/filters_provider.dart';


class Recipe extends ConsumerWidget{
  const Recipe({required this.meal,super.key});
 final Meal meal;
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final _favouriteMeals=ref.watch(favouriteMealsProvider);
    final isFavourite= _favouriteMeals.contains(meal);
    return Scaffold(
        appBar: AppBar(
          title: Text(meal.title),
          actions: [           //  'áctions' help us place icons on the right side of the appbar
            IconButton(onPressed:(){
              final wasAdded=ref.read(favouriteMealsProvider.notifier).toggleMealFavouriteStatus(meal);   //this is how the function toggleMealFavouriteStatus is triggered from Provider

              ScaffoldMessenger.of(context).clearSnackBars();   //scaffold messnger gets triggered
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      duration: Duration(seconds: 2),
                      content: Text(wasAdded?'Meal removed From Favourites':'Added as Favourites'))   //default duration is set to 4s...you can change duration of popup from here
              );

            }
            , icon:AnimatedSwitcher(     //adding a rotation animation to the star icon.No animation controller is required for implicit animations
                    duration:Duration(milliseconds: 300),
                    transitionBuilder: (child,animation) {
                      return RotationTransition(
                        turns: Tween(begin: 0.6,end:1.0).animate(animation),
                          child: child    //passes either the star or star_border icon
                      );
                    },
                    child:Icon(isFavourite?Icons.star:Icons.star_border,key: ValueKey(isFavourite),))
             )
          ],
        ),

        body:SingleChildScrollView(    //singleChildScroll view is used to make the list scrollable.It was used because the items rendered are relatively less and gets centered automatically
          child: Column(
              children: [
                Hero(    //transition between the two screens
                  tag:meal.id,
                  child: Image.network(meal.imageUrl,   //image
                  height:200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height:14),
                Text('Ingredients',style: titleLargeOnPrimary(context)),    //ingredients
                const SizedBox(height:14),
                for(final ingredient in meal.ingredients)
                  Text(ingredient,style: bodyLargeOnBg(context)),

                const SizedBox(height:24),

                Text('Recipe',style: titleLargeOnPrimary(context)),   //recipe
                const SizedBox(height:14),
                for(final step in meal.steps)
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                      child: Text(step,style: bodyLargeOnBg(context),textAlign: TextAlign.center)
                  ),
                const SizedBox(height:24)

              ],
            ),
          ),
      );
  }

}