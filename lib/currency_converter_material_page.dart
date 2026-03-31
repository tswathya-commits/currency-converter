import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget{
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPage();
}

class _CurrencyConverterMaterialPage extends State<CurrencyConverterMaterialPage>{

  double result = 0;//to store the final result 
  final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context){
    final border = OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 3,
                      style: BorderStyle.solid
                    ),
                  borderRadius: BorderRadius.all(Radius.circular(10))
    );
                  
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 40, 51, 112),
      appBar: AppBar(
        backgroundColor:Color.fromARGB(255, 40, 51, 112) ,
        title: const Text("Currency Converter", 
          style: TextStyle(color: Colors.white,
          ),
        ),
      ), 
      body:Center( 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //crossAxisAlignment: CrossAxisAlignment.end,
          children: [
               Text(
                  'INR $result',
                  style: const TextStyle(
                    fontSize: 55,
                    fontWeight: FontWeight.bold,
                    color:Color.fromRGBO(255, 255, 255, 1)
                  ),
                ),
            
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: textEditingController,//to get the access of the value inputed by the user
                style: TextStyle(color: Color.fromARGB(255, 12, 12, 12)),
                decoration: InputDecoration(
                  hintText: 'Please enter the amount in USD',
                  hintStyle: TextStyle(
                    color: Color.fromARGB(98, 43, 39, 39),
                  ),
                  prefixIcon: Icon(Icons.monetization_on_outlined),
                  prefixIconColor: Color.fromARGB(98, 43, 39, 39),
              
                  filled: true,
                  fillColor: Color.fromARGB(255, 250, 252, 252),
              
                  focusedBorder: border,
                  enabledBorder: border,
                  
                ),
                keyboardType: TextInputType.numberWithOptions
                  (decimal: true), 
                ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextButton(
                //every application have three mode: Debug, release, profile
                //debug is basically testing adding features editing code etc
                //release is app in production mode we dont see much error even if any
                //profile is mix of release and debug mode , it is basically release mode but with error messages
                //so basically the print function in onPressed could only be used if the system isin debug mode
                //could be done in two wys either use command called debugprint instead of just print
                //or check the mode of the system using kDebugMode
              
                onPressed: () {
                  setState(() {
                    result = double.parse(textEditingController.text)*94.85; //textEditingController.text gives a string . So we must first convert to integer using parse
                  });
                  
                },
                style: ButtonStyle(//now you can observe that in prperty below we need to again and again use WidgetStatePrpoprtyAll
                //To avoid doing that we simplay just use the command 'ButtonStyle.styleform'
                  backgroundColor:const WidgetStatePropertyAll(Colors.black),
                  foregroundColor:const WidgetStatePropertyAll(Colors.white),
                  minimumSize:const WidgetStatePropertyAll(Size(double.infinity, 50)),// double.infinity ->it wouols take the intire width of the device
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  ))
                ), 
                child:const Text("Convert"),
              ),
            )
          ],
          ),
        ),
      );
  }
}

  