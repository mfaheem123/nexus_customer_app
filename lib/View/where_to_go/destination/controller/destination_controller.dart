import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DestinationController extends GetxController {
  // destinationScreen controller
  var selectedItem =(0).obs;
  var showInterchange = true.obs;
  var controllers = <TextEditingController>[].obs;
  final TextEditingController pickUp=TextEditingController();// observable list
  final TextEditingController dropOff=TextEditingController();// observable list

  final stations = [
    {"name": "SUNNYMEADS RAILWAY STATION", "code": "SL3 9PX"},
    {"name": "BURNHAM RAILWAY STATION", "code": "SL1 6JT"},
    {"name": "SLOUGH RAILWAY STATION", "code": "SL1 1XW"},
    {"name": "WRAYSBURY RAILWAY STATION", "code": "TW19 5NW"},
    {"name": "PAKISTAN KARACHI SINDHI", "code": "TW19 5NW"},
    {"name": "SUNNYMEADS RAILWAY STATION", "code": "SL3 9PX"},
    {"name": "BURNHAM RAILWAY STATION", "code": "SL1 6JT"},
    {"name": "SLOUGH RAILWAY STATION", "code": "SL1 1XW"},
    {"name": "WRAYSBURY RAILWAY STATION", "code": "TW19 5NW"},
  ].obs;

  void selectedContainer(int index){
    selectedItem.value= index;
  }



  void swapField(){
    String temp = pickUp.text;
    pickUp.text=dropOff.text;
    dropOff.text=temp;
  }



  void addField() {
    showInterchange.value=false;
    if (controllers.length < 2) {
      controllers.add(TextEditingController());
    } else {
      Get.snackbar(
        "",
        "",
        titleText: const SizedBox.shrink(),
        messageText: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Color(0xFF262C60),
                  borderRadius: BorderRadius.circular(3),
                  image: DecorationImage(image: AssetImage('assets/logo.png'))),

            ),
            const SizedBox(width: 14),
            const Text(
              "Can't add more than 2 Via",
              style: TextStyle(color: Colors.white, fontSize: 15),
            ),
          ],
        ),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.grey.shade900,
        borderRadius: 10,
        margin: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
          padding: EdgeInsets.only(
            left: 12,
            right: 12,
            bottom: 12,
            top: 4,
          ),
        duration: const Duration(seconds: 2),
      );



      // Fluttertoast.showToast(
      //   backgroundColor: Colors.grey.shade900,
      //     toastLength: Toast.LENGTH_SHORT,
      //     gravity: ToastGravity.BOTTOM,
      //     msg: "Can't add more than 2 Via",
      // textColor: Colors.white,
      //   fontSize: 16.0,
      // );
    }
  }

  void removeField(int index) {
    controllers[index].dispose();
    controllers.removeAt(index);
    if(controllers.isEmpty){
      showInterchange.value=true;
    }
  }
  // ADD HOME Controller

  var suggestions = <Map<String, String>>[].obs; // ✅ now stores map objects
  var inputText = ''.obs;
  final TextEditingController addHome=TextEditingController();// observable list

  final FocusNode suggestionFocusNodeAddHome = FocusNode();       // For TextField only



  void onInputChanged(String value) {
    inputText.value = value;

    if (value.isEmpty) {
      suggestions.clear();
    } else {
      suggestions.value = stations
          .where((station) =>
      station["name"]!.toLowerCase().contains(value.toLowerCase())
          ||
          station["code"]!.toLowerCase().contains(value.toLowerCase())
      )
          .toList();
    }
  }
  void selectSuggestion(Map<String, String> station) {
    final value = station["name"]!;
      addWork.text = value;
      inputText.value = value;
      addWork.selection = TextSelection.collapsed(offset: value.length); // maintain cursor
    suggestions.clear();
// 👇 return the station back to the first screen
//     Get.back(result: station);
  }
  @override
  void onClose() {
    suggestionFocusNodeAddHome.dispose();
    pickUp.dispose();
    dropOff.dispose();
    suggestionFocusNodeAddHome.dispose();
    super.onClose();
  }
  // ADD Work Controller

  final FocusNode suggestionFocusNodeAddWork = FocusNode();// For TextField only
  final TextEditingController addWork =TextEditingController();// observable list
  var workAddress = <String, String>{}.obs;

  void resetSearch() {
    inputText.value = "";
    suggestions.clear();
  }


  // Drawer controller
var   isSelected=0.obs;

  void timerSelection(int index){
    isSelected.value=index;
  }

}
