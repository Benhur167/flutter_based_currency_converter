import 'package:flutter/material.dart';

//1. Create a variable that stores the converted currency value
//2. Create a function that multiplies the value given by the textfield with 83.95
//3. Store the value in the variable that we have created
//4. Display the variable
class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  // Widgets are always immutable, to make the entire _CurrencyConverterMaterialPageState mutable, we use the State
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  // TextEditingController gives us access to the text in the entire widget wherever we want
  void convert() {
    setState(() {
      result = double.parse(textEditingController.text) * 94.91;
      // setState is accessible throughout our _CurrencyConverterMaterialPageState
    });
  }

  @override
  void dispose(){     //Dispose is called whenever the widget is no longer existing 
    textEditingController.dispose(); //avoids memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      //Color(0xAARRGGBB)
      borderSide: const BorderSide(
        color: Colors.black,
        width: 2.0,
        style: BorderStyle.solid,
        strokeAlign: BorderSide.strokeAlignOutside,
      ),
      borderRadius: BorderRadius.circular(20.0),
    );

    return Scaffold(
      // returning widget field
      // Scaffold gives access to add everything related to one specific page like headers, body, footers etc
      backgroundColor: const Color.fromARGB(235, 139, 225, 236),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(235, 139, 225, 236),
        elevation: 0,
        title: const Text("Currency Converter",
            style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          // for column mainaxis = Vertical and crossaxis = Horizontal
          mainAxisAlignment: MainAxisAlignment.center, // vertical
          children: [
            // int -> string = integervalue.toString()
            // string->int = int.parse(stringvalue)
            Text(
              "₹ ${result != 0 ? result.toStringAsFixed(3) : result.toStringAsFixed(0)}", // string interpolation
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(0, 0, 0, 1),
              ),
            ),
            Padding(
              // to eliminate space of the widget from the screen by pixels
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: textEditingController,
                style: const TextStyle(
                    color: Colors.black,
                ),
                decoration: InputDecoration(
                  hintText: "Please enter the amount in USD:",
                  hintStyle: const TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(Icons.monetization_on_outlined),
                  // suffix puts at right-hand side
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: ElevatedButton(
                onPressed: convert,
                style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll(Colors.black),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                child: const SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: Center(
                    child: Text('Convert'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}