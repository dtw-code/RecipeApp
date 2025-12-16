import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:meals/widgets/meal_item_subwidget/card_bottom_widget.dart';
import 'package:meals/screens/recipe.dart';
class MealItem extends StatelessWidget{
  const MealItem({super.key,required this.meal,required this.selectedRecipe});
  final Meal meal;
  final void Function(Meal meal) selectedRecipe;
  @override
  Widget build(BuildContext context) {
    return Card(
        margin: const EdgeInsets.all(8),    //margin between the stacks
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),    //give a circularish rounded border to the cards
        clipBehavior: Clip.hardEdge,   //any content which goes out of the box gets cropped
        elevation: 2,   //adds the shadow


     child:InkWell(   //Inkwell is used to make a card tappable
      onTap: ()=>selectedRecipe(meal),
      child:Stack(
        children: [
          Hero(    //adds animation between the two screens
            tag: meal.id,
            child: FadeInImage(placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(meal.imageUrl),  //display the image with slow fade in,NetworkImageis used to show via image URL
                fit: BoxFit.cover,
                height: 200,
                width: double.infinity),
          ),


          Positioned(     //second element of the stack (on top of the image)
              bottom:0,  //dsitance from bottom,right,left is 0 which means that the container is at bottom
              right:0,
              left:0,
            child: Container(
            width: 300,
            color: Colors.black54,    //transparent black
            padding:const EdgeInsets.symmetric(vertical: 6,horizontal: 44),
            child:Column(
              children: [
                Text(meal.title,
                    maxLines: 2,
                    textAlign:TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                        color: Theme.of(context).colorScheme.onBackground,
                        fontWeight: FontWeight.bold,
                        fontSize: 20
                )),                                              //max two lines...if overflow then use dots like ....

                const SizedBox(height:12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MealItemTrait(icon: Icons.schedule, label: '${meal.duration} min'),
                    const SizedBox(width:12),
                    MealItemTrait(icon: Icons.work, label: meal.complexity.name[0].toUpperCase()+meal.complexity.name.substring(1)),
                    const SizedBox(width:12),
                    MealItemTrait(icon: Icons.attach_money, label: meal.affordability.name[0].toUpperCase()+meal.affordability.name.substring(1)),

                  ],
                )
              ]
            )
          )),

      ]
      )
    ));
  }
  }
