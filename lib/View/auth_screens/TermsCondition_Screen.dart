
import 'package:flutter/material.dart';
import 'package:nexus_customer_app/View/auth_screens/register_screen.dart';
class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container( 
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () =>   Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            RegisterScreen()// TermsconditionScreen(),
                    ),)
                ),
                SizedBox(height: 10),
                Text(
                  "Hello 👋",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Before  you create an account, please read and accept our Terms & Conditions",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Terms & Conditions",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("Last updated: 15 February 2025",
                        style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 10),
                    _buildSection("1. Conditions of use",
                        "By using this app, you certify that you have read and reviewed this Agreement and that you agree to comply with its terms. If you do not want to be bound by the terms of this Agreement, you are advised to stop using the app accordingly. DailyUI only grants use and access of this app, its products, and its services to those who have accepted its terms."),
                    _buildSection("2. Privacy policy",
                        "Before you continue using our app, we advise you to read our privacy policy regarding our user data collection. It will help you better understand our practices."),
                    _buildSection("3. Intellectual property",
                        "You agree that all materials, products, and services provided on this app are the property of DailyUI, its affiliates, and licensors including all copyrights, trade secrets, trademarks, patents, and other intellectual property. You also agree that you will not reproduce..."),
                  ],
                ),
              ),
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.all(20),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Expanded(
          //         child: OutlinedButton(
          //           onPressed: () {},
          //           child: Text("Decline",
          //           style: TextStyle(
          //             color: Colors.black
          //           ),
          //           ),
          //           style: OutlinedButton.styleFrom(
          //             side: BorderSide(color: Colors.black),
          //             foregroundColor: Colors.grey,
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(10),
          //             ),
          //           ),
          //         ),
          //       ),
          //       SizedBox(width: 10),
          //       Expanded(
          //         child: ElevatedButton(
          //           onPressed: () {},
          //           child: Text("Accept",
          //           style: TextStyle(
          //             color: Colors.white
          //           ),
          //
          //           ),
          //           style: ElevatedButton.styleFrom(
          //             backgroundColor: Colors.purple,
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(10),
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            content,
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
