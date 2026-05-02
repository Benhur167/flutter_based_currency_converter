import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State<CurrencyConverterCupertinoPage>{
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  // TextEditingController gives us access to the text in the entire widget wherever we want
  void convert() {
    setState(() {
      result = double.parse(textEditingController.text) * 83.95;
      // setState is accessible throughout our _CurrencyConverterMaterialPageState
    });
  }
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // returning widget field
      // Scaffold gives access to add everything related to one specific page like headers, body, footers etc
      backgroundColor: const Color.fromARGB(235, 139, 225, 236),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor:Color.fromARGB(235, 139, 225, 236),
        middle: Text("Currency Converter"),
      ),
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
              child: CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(
                    color: CupertinoColors.black,
                ),
                decoration: BoxDecoration
                (
                  color: CupertinoColors.white,
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(5),
                ),
                placeholder: "Please Enter the ammount in USD",
                prefix:const Icon(CupertinoIcons.money_dollar),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CupertinoButton(
                onPressed: convert,
                color: CupertinoColors.black,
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
      );
  }
}