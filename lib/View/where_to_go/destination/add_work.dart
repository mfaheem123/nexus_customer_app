import 'package:flutter/material.dart';

import 'controller/destination_controller.dart';
import 'package:get/get.dart';

class AddWork extends StatelessWidget {
  AddWork({super.key});

  final DestinationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Column(
          children: [
            Container(
              width: size.width,
              padding: EdgeInsets.symmetric(horizontal:10),
              decoration: BoxDecoration(
                color: const Color(0xFF252A30),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: SafeArea(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),

                      GestureDetector(
                          onTap: () {
                            if (controller.addWork.text.isNotEmpty) {
                              Get.back(result: {"name": controller.inputText.value});
                            } else {
                              Get.back(); // user didn’t enter anything
                            }
                          },
                          child: Icon(Icons.arrow_back,color: Colors.white,)),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                textField(context,Icons.location_on,'ADD WORK',controller.addWork),

                                const SizedBox(height: 40),

                              ],
                            ),

                          ),

                        ],
                      ),
                    ]),
              ),
            ),
            Expanded(
              child: Obx(() {
                if(controller.suggestions.isNotEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          separatorBuilder: (_, __) {
                            return SizedBox(height: 10,);
                          },
                          itemCount: controller.suggestions.length,
                          itemBuilder: (context, index) {
                            final station = controller.suggestions[index];
                            return InkWell(
                              onTap: ()=>controller.selectSuggestion(station),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(width: 10,),
                                  CircleAvatar(
                                      radius: 15,
                                      backgroundColor: Colors.white10,
                                      child: Icon(Icons.location_on, color: Colors.white, size: 13,)),
                                  SizedBox(width: 20,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        station["name"]!,
                                        style: const TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        station["code"]!,
                                        style: const TextStyle(color: Colors.grey,fontSize: 14),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            );


                            //   ListTile(
                            //   leading: Icon(Icons.train, color: Colors.white),
                            //   title: Text(
                            //     station["name"]!,
                            //     style: const TextStyle(color: Colors.white),
                            //   ),
                            //   subtitle: Text(
                            //     station["code"]!,
                            //     style: const TextStyle(color: Colors.grey),
                            //   ),
                            //   // onTap: () {
                            //   //   Get.snackbar("Selected", station["name"]!);
                            //   // },
                            // );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return SizedBox.shrink();
              }),
            ),

          ]),
    );
  }
  Widget textField(BuildContext context,IconData icon,String label,TextEditingController Ctrl){
    final size =MediaQuery.of(context).size;
    return  Row(
      children: [
        Icon(icon, color: Colors.white,size: 15,),
        SizedBox(width: 4),

        /// 👇 THIS IS IMPORTANT
        SizedBox(
          height:45,
          width: size.width*0.85,
          child: TextFormField(
            controller: Ctrl,
            focusNode: controller.suggestionFocusNodeAddWork,
            onChanged: controller.onInputChanged,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(top: 5,left: 15),
              labelText: label,
              hintText: 'Search address',
              labelStyle:  TextStyle(
                  color: Colors.white, fontSize: 15,fontWeight: FontWeight.bold),
              hintStyle: const TextStyle(color: Colors.white38),
              suffixIcon:  IconButton(
                  onPressed: (){
                    Ctrl.clear();
                    controller.suggestions.clear();
                  },
                  icon: Icon(Icons.clear, color: Colors.white38,size: 20,)),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white,width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide:  BorderSide(color: Colors.white,width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.transparent,
            ),
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

}
