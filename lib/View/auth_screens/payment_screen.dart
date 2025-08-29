import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'notification.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // Variables to track selected payment methods
  bool _isCashSelected = false;
  bool _isAccountSelected = false;
  bool _isCreditCardSelected = false;
  List<String> paymentMethod = [];

  savePaymentMethod() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList("paymentmethod", paymentMethod);
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => const NotificationPopupScreen()));
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
        // appBar: AppBar(
        //     backgroundColor: Color.fromARGB(255, 30, 1, 44),
        //     leading: GestureDetector(
        //         onTap: () {
        //           // Navigator.pushReplacement(
        //           //     context,
        //           //     MaterialPageRoute(
        //           //         builder: (context) => const LoginScreen()));
        //         },
        //         child: Padding(
        //             padding: const EdgeInsets.only(left: 15),
        //             child: Icon(Icons.arrow_back,
        //                 color: Colors.white, size: 40)))),
        body: Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [
              Color.fromARGB(255, 30, 1, 44),
              Color.fromARGB(255, 227, 194, 242),
            ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
            child: SafeArea(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                  // Back button aligned to the left
                  // Padding(
                  //   padding: const EdgeInsets.all(24.0),
                  //   child: Row(
                  //     children: [
                  //       IconButton(
                  //         icon: const Icon(Icons.arrow_back,
                  //             color: Colors.white, size: 40),
                  //         onPressed: () {
                  //           Navigator.pushReplacement(
                  //             context,
                  //             MaterialPageRoute(
                  //               builder: (context) => const LoginScreen(),
                  //             ),
                  //           );
                  //           // Navigation logic
                  //         },
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  SizedBox(height:screenHeight/7 ),

                  // Heading
                  const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Payments',
                          style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white))),
                  const SizedBox(height: 50),

                  // Payment Details or Form Inputs (Optional)
                  const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Choose a payment method',
                          style: TextStyle(
                              fontSize: 20,
                              color: Color.fromARGB(255, 183, 181, 181)))),
                  const SizedBox(height: 30),

                  // Cash Payment Option with checkbox and dollar note icon
                  _buildPaymentOption(
                      'Cash',
                      Icons.attach_money, // Dollar note icon
                      _isCashSelected, (bool? value) {
                    setState(() {
                      _isCashSelected = value ?? false;
                      if (_isCashSelected == true) {
                        paymentMethod.add("Cash");
                        _isCreditCardSelected = false;
                        _isAccountSelected = false;

                      } else {
                        paymentMethod.remove("Cash");
                      }
                    });
                  }),

                  // Account Payment Option with checkbox and icon
                  _buildPaymentOption(
                    'Account',
                    Icons.account_balance,
                    _isAccountSelected,
                    (bool? value) {
                      setState(() {
                        _isAccountSelected = value ?? false;
                        if (_isAccountSelected == true) {
                          paymentMethod.add("Account");
                          _isCreditCardSelected = false;
                          _isCashSelected = false;
                        } else {
                          paymentMethod.remove("Account");
                        }
                      });
                    },
                  ),

                  // Credit Card Payment Option with checkbox and icon
                  _buildPaymentOption(
                    'Credit Card',
                    Icons.credit_card,
                    _isCreditCardSelected,
                    (bool? value) {
                      setState(() {
                        _isCreditCardSelected = value ?? false;
                        if (_isCreditCardSelected == true) {
                          paymentMethod.add("Credit Card");
                          _isAccountSelected = false;
                          _isCashSelected = false;
                        } else {
                          paymentMethod.remove("Credit Card");
                        }
                      });
                    },
                  ),

                  const SizedBox(height: 30),
                  const Center(
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                              'This section is just for security reasons and all data will be secure',
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Color.fromARGB(255, 207, 203, 203)),
                              textAlign: TextAlign.center))),

                  const SizedBox(height: 70),

                  // Done Button
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ElevatedButton(
                          onPressed: () {
                            savePaymentMethod();
                          },
                          style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:
                                  const Color.fromARGB(255, 106, 24, 130),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 150, vertical: 22),
                              textStyle: const TextStyle(fontSize: 28),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16))),
                          child: const Text('Done',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ))),
                ]))));
  }

  // Helper method to build payment options with checkbox and icon
  Widget _buildPaymentOption(
      String label, IconData icon, bool isSelected, Function(bool?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 85, vertical: 10),
      child: SizedBox(
        width: 300,
        child: Row(
          children: [
            // Checkbox with a circle
            Checkbox(
        
                value: isSelected,
                onChanged: onChanged,
                shape: const CircleBorder(),
                activeColor: Colors.white,
                checkColor: Color.fromARGB(255, 106, 24, 130)),
            // Payment label and icon
            Icon(icon, color:  Colors.white, size: 32),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? Colors.white // Lime green when selected
                    : Colors.white, // Default white when not selected
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
