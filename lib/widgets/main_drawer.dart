import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meals/styles/textstyle.dart';
class MainDrawer extends StatelessWidget{
  const MainDrawer({super.key,required this.onSelectScreen});

  final void Function(String identifier) onSelectScreen;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(         //header
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primaryContainer,
                    Theme.of(context).colorScheme.primaryContainer.withOpacity(0.8)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight
                  )
               ),
            child:Row(
              children: [
                Icon(Icons.fastfood,
                    size: 20,
                    color:Theme.of(context).colorScheme.primary),
                const SizedBox(width: 18),
                Text('Cooking Up!',style:titleLargeOnPrimary(context))
              ]
            )
    ),
          ListTile(
            leading: Icon(Icons.restaurant,color:Theme.of(context).colorScheme.onBackground,size: 24,),   //front part of the row (built in feature)
            title: Text('Meals',style: bodyLargeOnBg(context)),
            onTap: (){
              onSelectScreen('meals');
            },

          ),
          ListTile(
            leading: Icon(Icons.settings,color:Theme.of(context).colorScheme.onBackground,size: 24,),   //front part of the row (built in feature)
            title: Text('Filters',style: bodyLargeOnBg(context)),
            onTap: (){
              onSelectScreen('filters');
            },

          )
    ]
      )
    );
  }
}