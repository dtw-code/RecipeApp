import 'package:flutter/material.dart';

TextStyle bodyLargeOnBg(BuildContext context) {      //textstyle is the name of predefined class...it cant be of any name
  return Theme.of(context).textTheme.bodyLarge!.copyWith(
    color: Theme.of(context).colorScheme.onBackground,
  );
}

TextStyle headlineLargeOnBg(BuildContext context) {      //textstyle is the name of predefined class...it cant be of any name
  return Theme.of(context).textTheme.headlineLarge!.copyWith(
    color: Theme.of(context).colorScheme.onBackground,
  );}

  TextStyle displayLargeOnBg(BuildContext context) {
    //textstyle is the name of predefined class...it cant be of any name
    return Theme
        .of(context)
        .textTheme
        .displayLarge!
        .copyWith(
      color: Theme
          .of(context)
          .colorScheme
          .onBackground,
    );
  }
    TextStyle displayLargeOnPrimary(BuildContext context) {      //textstyle is the name of predefined class...it cant be of any name
      return Theme.of(context).textTheme.displayLarge!.copyWith(
        color: Theme.of(context).colorScheme.primary,
      );
}
TextStyle titleLargeOnPrimary(BuildContext context) {
  //textstyle is the name of predefined class...it cant be of any name
  return Theme
      .of(context)
      .textTheme
      .titleLarge!
      .copyWith(
    color: Theme
        .of(context)
        .colorScheme
        .primary,
  );
}
TextStyle LabelMediumOnBg(BuildContext context) {      //textstyle is the name of predefined class...it cant be of any name
  return Theme.of(context).textTheme.labelMedium!.copyWith(
    color: Theme.of(context).colorScheme.onBackground,

  );
}