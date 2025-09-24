import 'package:flutter/material.dart';
import 'button_container.dart';

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => CalculatorAppState();
}

class CalculatorAppState extends State<CalculatorApp> {
  String userInput = '';
  String display = '0';
  double firstNumber = 0;
  double secondNumber = 0;
  String operation = '';
  bool resetDisplay = true;
  bool newCalculation = true;
  Color grey = Color.fromARGB(255, 30, 50, 65);
  Color blue = Color.fromARGB(255, 1, 37, 67);

  void onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        display = '0';
        userInput = '';
        firstNumber = 0;
        secondNumber = 0;
        operation = '';
        resetDisplay = true;
      } else if (buttonText == '+/-') {
        if (display != '0' && display != 'Error') {
          if (display.startsWith('-')) {
            display = display.substring(1); // Remove "-" to make positive
            userInput = userInput.startsWith('-')
                ? userInput.substring(1)
                : userInput;
          } else {
            display += '-'; // Add "-" to make negative
            userInput += '-';
          }
        }
      } else if (['+', '-', '*', '/', '%'].contains(buttonText)) {
        if (userInput.isEmpty || resetDisplay) {
          userInput = display + " " + buttonText + ' ';
        } else {
          userInput += buttonText + ' ';
        }

        firstNumber = double.parse(display); // setting firstNumber
        operation = buttonText;
        resetDisplay = true;

        if (resetDisplay) {
          firstNumber = double.parse(display);
          resetDisplay = false;
        } else if (!resetDisplay && secondNumber != 0) {
          secondNumber = double.parse(display);
          calculateResult();
          firstNumber = double.parse(display);
        } else {
          firstNumber = double.parse(display);
        }
        operation = buttonText;
        resetDisplay = true;
      } else if (buttonText == '=') {
        if (operation.isNotEmpty) {
          secondNumber = double.parse(display);
          calculateResult();
          userInput = '';
          resetDisplay = true;
        }
      } else if (buttonText == '.') {
        if (!display.contains('.') && !resetDisplay) {
          display += '.';
          userInput += '.';
        } else if (resetDisplay) {
          display = '0. ';
          userInput = '0. ';
          resetDisplay = false;
        }
      } else if (buttonText == 'Del') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
          if (userInput.isNotEmpty) {
            // ADD this block
            userInput = userInput.substring(0, userInput.length - 1);
          }
        } else {
          display = '0';
          userInput = '';
        }
      } else {
        if (display == '0' || resetDisplay) {
          // secondNumber = double.parse(display);
          display = buttonText;
          userInput = resetDisplay ? buttonText : userInput + buttonText;
          resetDisplay = false;
        } else {
          display += buttonText;
          userInput += buttonText;
        }
      }
    });
  }

  void calculateResult() {
    if (operation.isNotEmpty) {
      double result = 0;
      switch (operation) {
        case '+':
          result = (firstNumber + secondNumber);
          break;
        case '-':
          result = (firstNumber - secondNumber);
          break;
        case '*':
          result = (firstNumber * secondNumber);
          break;
        case '/':
          result = secondNumber == 0
              ? double.infinity
              : (firstNumber / secondNumber);
          break;
        case '%':
          result = firstNumber * (secondNumber / 100);
          break;
        default:
          result = double.nan;
      }

      if (result.isInfinite || result.isNaN) {
        display = 'Error';
      } else {
        display = result.toString();
        if (display.endsWith('.0')) {
          display = display.substring(0, display.length - 2);
        }
      }

      // reset for next operation
      operation = '';
      resetDisplay = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var height = size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 1, 37, 67),
              Color.fromARGB(175, 1, 37, 67),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.05),

            // // USER INPUT DISPLAY (NEW)
            // Container(
            //   width: 350,
            //   height: 40,
            //   margin: EdgeInsets.only(bottom: 10),
            //   padding: EdgeInsets.symmetric(horizontal: 20),
            //   alignment: Alignment.centerRight,
            //   decoration: BoxDecoration(
            //     color: Colors.black.withOpacity(0.3),
            //     borderRadius: BorderRadius.circular(10),
            //     border: Border.all(color: Colors.blue.shade200, width: 1),
            //   ),
            //   child: Text(
            //     userInput,
            //     style: TextStyle(
            //       fontSize: 18,
            //       color: Colors.white70,
            //       fontWeight: FontWeight.w300,
            //     ),
            //     overflow: TextOverflow.ellipsis,
            //   ),
            // ),

            // MAIN RESULT DISPLAY
            Container(
              width: 350,
              height: 80,
              margin: EdgeInsets.only(bottom: 20),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                // border: Border.all(color: Colors.blue.shade300, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    offset: Offset(3.5, 2.5),
                    blurRadius: 3,
                    spreadRadius: 2,
                  ),
                ],
                color: blue,
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  display,
                  style: TextStyle(
                    fontSize: 48,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Button grid
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  //  Container(height: MediaQuery.of(context).,)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "C",
                        onTap: () => onButtonPressed("C"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "+/-",
                        onTap: () => onButtonPressed("+/-"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "%",
                        onTap: () => onButtonPressed("%"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "/",
                        onTap: () => onButtonPressed("/"),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "7",
                        onTap: () => onButtonPressed("7"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "8",
                        onTap: () => onButtonPressed("8"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "9",
                        onTap: () => onButtonPressed("9"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "*",
                        onTap: () => onButtonPressed("*"),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "4",
                        onTap: () => onButtonPressed("4"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "5",
                        onTap: () => onButtonPressed("5"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "6",
                        onTap: () => onButtonPressed("6"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "-",
                        onTap: () => onButtonPressed("-"),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "1",
                        onTap: () => onButtonPressed("1"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "2",
                        onTap: () => onButtonPressed("2"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "3",
                        onTap: () => onButtonPressed("3"),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "+",
                        onTap: () => onButtonPressed("+"),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "0",
                        onTap: () => onButtonPressed("0"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: ".",
                        onTap: () => onButtonPressed("."),
                      ),
                      ButtonContainer(
                        buttonColor: grey,
                        buttonText: "Del",
                        onTap: () => onButtonPressed("Del"),
                      ),
                      ButtonContainer(
                        buttonColor: blue,
                        buttonText: "=",
                        onTap: () => onButtonPressed("="),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
