import 'package:currency_converter/currency_converter_cupertino.dart';
import 'package:currency_converter/currency_converter_material_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
/*Everthing in flutter is a widget.
Widget can be considered as the every class we make and can be called in the build function without errors*/

/*Types of Widgets
1.Stateless Widget=state is immutable
2.Stateful Widget=state can be changed
3.Inherited Widget*/

//Build function is a function which is used to render something on the screen

//State=Any data that determine how the widget should render,behave or look like
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){ //key is a class which helps identify and differentiate between widgets
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:CurrencyConverterMaterialPage(),
    );
  }
}

//material design=Google
//cupertino design=Apple

class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      home:CurrencyConverterCupertinoPage(),
    );
  }
}


