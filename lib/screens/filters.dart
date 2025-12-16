import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import 'package:meals/styles/textstyle.dart';
import 'package:meals/providers/filters_provider.dart';




class FilterScreen extends ConsumerWidget{
  const FilterScreen({super.key});



  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final activeFilters=ref.watch(FilterProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Filters'),
      ),

      body:Column(
          children: [
            SwitchListTile(                                 //each individual toggling icons with label
                value: activeFilters[Filter.glutenFree]!,      //variable value is true if the switch is on,false otherwise.. ! is added to tell dart that the value will not be empty
                onChanged: (newValue){            //value gets changed
                    ref.read(FilterProvider.notifier).setFilter(Filter.glutenFree, newValue);
                },
                title:Text('Gluten-Free',style:bodyLargeOnBg(context)),
                subtitle:Text('Only include gluten-free meals',style:LabelMediumOnBg(context)),
                activeColor: Theme.of(context).colorScheme.tertiary,    //color when the switch is activated
                contentPadding: EdgeInsets.only(left:34,right:22),
            ),
        
            SwitchListTile(
              value: activeFilters[Filter.lactoseFree]!,
              onChanged: (newValue){
                ref.read(FilterProvider.notifier).setFilter(Filter.glutenFree, newValue);
              },
              title:Text('Lactose-free',style:bodyLargeOnBg(context)),
              subtitle:Text('Only include Lactose-free meals',style:LabelMediumOnBg(context)),
              activeColor: Theme.of(context).colorScheme.tertiary,    //color when the switch is activated
              contentPadding: EdgeInsets.only(left:34,right:22),
            ),
        
            SwitchListTile(                                      //each individual toggling icons with label
              value: activeFilters[Filter.vegetarian]!,      //variable value is true if the switch is on,false otherwise
              onChanged: (newValue){
                ref.read(FilterProvider.notifier).setFilter(Filter.vegetarian, newValue);
              },
              title:Text('Vegatarian-Meal',style:bodyLargeOnBg(context)),
              subtitle:Text('Only include Veg meals',style:LabelMediumOnBg(context)),
              activeColor: Theme.of(context).colorScheme.tertiary,    //color when the switch is activated
              contentPadding: EdgeInsets.only(left:34,right:22),
            ),
        
            SwitchListTile(                                      //each individual toggling icons with label
              value: activeFilters[Filter.vegan]!,      //variable value is true if the switch is on,false otherwise
              onChanged: (newValue){
                ref.read(FilterProvider.notifier).setFilter(Filter.vegan, newValue);
              },
              title:Text('Vegan',style:bodyLargeOnBg(context)),
              subtitle:Text('Only include Vegan meals',style:LabelMediumOnBg(context)),
              activeColor: Theme.of(context).colorScheme.tertiary,    //color when the switch is activated
              contentPadding: EdgeInsets.only(left:34,right:22),
            ),
          ],
        ),

    );
  }
}