import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus_customer_app/routes/app_routes.dart';
import 'controller/destination_controller.dart';

class DestinationScreen extends StatelessWidget {
   DestinationScreen({super.key});
 final DestinationController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
body:  Column(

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

            Icon(Icons.arrow_back,color: Colors.white,),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      textField(context,Icons.location_on,'PICKUP',controller.pickUp),
                      const SizedBox(height: 12),
                      Obx(() => ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(), // so it behaves like Column
                        itemCount: controller.controllers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12), // 👈 spacing
                        itemBuilder: (context, index) {
                          final textController = controller.controllers[index];
                          return Row(
                            children: [
                              textField(context, Icons.location_on, 'ADD STOP ${index+1}', textController),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => controller.removeField(index),
                                child: const Icon(Icons.clear, color: Colors.white, size: 20),
                              ),
                            ],
                          );
                        },
                      )),



                      // Obx(()=>Column(
                       //   children:[
                       //
                       //   ...controller.controllers
                       //       .asMap()
                       //       .entries
                       //       .map((entry) {
                       //     int index = entry.key;
                       //     TextEditingController textController = entry.value;
                       //
                       //     return Row(
                       //       children: [
                       //
                       //         textField(context,Icons.location_on,'ADD STPOP ${index+1}', textController),
                       //         SizedBox(width: 4,),
                       //              GestureDetector(
                       //                  onTap: () => controller.removeField(index) ,
                       //                  child: Icon(Icons.clear, color: Colors.white,size: 20,)),
                       //
                       //       ],
                       //     );
                       //
                       //   }).toList(),
                       //     const SizedBox(height: 12),
                       //
                       // ]),
                       //     ),

                      SizedBox(height: 12),
                      textField(context,Icons.location_on,'DROPOFF',controller.dropOff),
                    ],
                  ),
                ),

                Obx(()=> controller.showInterchange.value? RotatedBox(
                  quarterTurns: 1, // rotates 90° → vertical
                  child:  GestureDetector(
                    onTap: controller.swapField,
                    child: Icon(
                      Icons.compare_arrows,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ):SizedBox.shrink()),

              ],
            ),

             const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                    onTap: controller.addField,
                    child: Text('+Add(Via)        ',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),)),
              ],
            ),
            const SizedBox(height: 20),

          ],
        ),

      ),
    ),
    SizedBox(height: 15,),
    Container(
      width: size.width*0.9,
      height: size.height*0.17,
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.white38),
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade900,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Column(
            mainAxisAlignment:MainAxisAlignment.center,
            children: [
              Obx(()=>GestureDetector(
                onTap: ()=>controller.selectedContainer(0),
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color:controller.selectedItem.value==0 ? Colors.white:Colors.white10,
                  ),
                  child: Icon(Icons.location_on,color : controller.selectedItem.value==0 ? Colors.black:Colors.white,),
                ),
              ),),

              Text('Address',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.white),)
            ],
          ),
          Column(
            mainAxisAlignment:MainAxisAlignment.center,
            children: [
              Obx(()=> GestureDetector(
                onTap: ()=>controller.selectedContainer(1),
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: controller.selectedItem.value==1 ? Colors.white:Colors.white10
                  ),
                  child: Icon(Icons.airplanemode_active,color : controller.selectedItem.value==1 ? Colors.black:Colors.white,),
                ),
              ),),

              Text('Airports',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.white),)
            ],
          ),
          Column(
            mainAxisAlignment:MainAxisAlignment.center,
            children: [
              Obx(()=>GestureDetector(
                onTap: ()=>controller.selectedContainer(2),
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: controller.selectedItem.value==2 ? Colors.white:Colors.white10
                  ),
                  child: Icon(Icons.train_outlined, color : controller.selectedItem.value==2 ? Colors.black:Colors.white,),
                ),
              ),),

              Text('Stations',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.white),)
            ],
          ),
        ],
      ),
    ),
    SizedBox(height: 15,),
    GestureDetector(
      onTap: ()=>Get.toNamed(AppRoutes.addHome),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(width: 15,),
          Icon(Icons.home,color: Colors.white,),
          SizedBox(width: 15,),
          Text('Add Home',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: Colors.white),),
      
        ],
      ),
    ),
    SizedBox(height: 20,),
    Obx(() {
      if (controller.workAddress.isNotEmpty) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(width: 15),
                Icon(Icons.home_work, color: Colors.white),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Work",
                      style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: Colors.white,height: 1.2),),
                    Text(
                      controller.workAddress["name"] ?? "",
                      style: TextStyle(fontSize: 17, color: Colors.white,fontWeight: FontWeight.w300,height: 1.2),
                    ),
                  ],
                ),
              ],
            ),
            IconButton(
              icon: Icon(Icons.delete_forever, color: Colors.white,size: 15,),
              onPressed: () {
                Get.defaultDialog(
                  title: '',
                  titlePadding: EdgeInsets.zero,
                  // middleText: "You want to delete your work location?",
                  // titleStyle: TextStyle(fontSize: 20),
                  // middleTextStyle: TextStyle(fontSize: 16),
                  barrierDismissible: false,
                  // prevents closing by tapping outside
                  backgroundColor: Colors.white,
                  radius: 10,
                  // 🔹 makes border radius rounded

                  // You can use 'content' to add custom widgets
                  content: Column(
                    children: [
                      Text(
                        "Are you sure?",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w400),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 10),
                      Icon(Icons.error_outline_sharp, color: Colors.orange.withOpacity(0.7),
                        size: 50,), // 🔹 alert icon
                      const SizedBox(height: 5),
                      Text(
                        "You want to delete your work location?",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w300),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  actions: [
                    // ✅ Yes button (LEFT)
                    GestureDetector(
                      onTap: () {
                        controller.workAddress.clear();
                        controller.suggestions.clear();
                        controller.addWork.clear();
                        Get.back();
                      },
                      child: Container(
                        width: 70,
                        padding: EdgeInsets.symmetric( vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.deepOrange.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "Yes",
                          style: TextStyle(color: Colors.white, fontSize: 16,),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                    // ❌ No button (RIGHT)
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        width: 70,
                        padding: EdgeInsets.symmetric( vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[600],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "No",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],

                );
              }),

          ],
        );
      } else {
        return GestureDetector(
          onTap: () async {
            controller.resetSearch();
            final result = await Get.toNamed(AppRoutes.addWork);
            if (result != null) {
              controller.workAddress.value = Map<String, String>.from(result);
            }
          },
          child: Row(
            children: [
              SizedBox(width: 15),
              Icon(Icons.home_work, color: Colors.white),
              SizedBox(width: 15),
              Text(
                'Add Work',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            ],
          ),
        );
      }
    }),

    SizedBox(height: 10,),

    // Station List only when Stations is selected
    Expanded(
      child: Obx(() {
        if (controller.selectedItem.value == 2) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 8, bottom: 4),
                child: Text(
                  'Stations',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  separatorBuilder: (_,__){return SizedBox(height: 10,);},
                  itemCount: controller.stations.length,
                  itemBuilder: (context, index) {
                    final station = controller.stations[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(width: 10,),
                        Icon(Icons.train, color: Colors.white,size: 17,),
                        SizedBox(width: 20,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                          Text(
                               station["name"]!,
                               style: const TextStyle(color: Colors.white),
                             ),
                    Text(
                         station["code"]!,
                        style: const TextStyle(color: Colors.grey),
                       ),
                          ],
                        )
                      ],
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
        }else  if (controller.selectedItem.value == 1) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 8, bottom: 4),
                child: Text(
                  'Airports',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  separatorBuilder: (_,__){return SizedBox(height: 10,);},
                  itemCount: controller.stations.length,
                  itemBuilder: (context, index) {
                    final airports = controller.stations[index];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(width: 10,),
                        Icon(Icons.train, color: Colors.white,size: 17,),
                        SizedBox(width: 20,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              airports["name"]!,
                              style: const TextStyle(color: Colors.white),
                            ),
                            Text(
                              airports["code"]!,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        )
                      ],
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
    // Expanded(
    //   child: Obx(() {
    //     if (controller.selectedItem.value == 1) {
    //       return Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           const Padding(
    //             padding: EdgeInsets.only(left: 12, top: 8, bottom: 4),
    //             child: Text(
    //               'Airports',
    //               style: TextStyle(
    //                 fontSize: 16,
    //                 fontWeight: FontWeight.bold,
    //                 color: Colors.white,
    //               ),
    //             ),
    //           ),
    //           Expanded(
    //             child: ListView.separated(
    //               padding: const EdgeInsets.symmetric(vertical: 4),
    //               separatorBuilder: (_,__){return SizedBox(height: 10,);},
    //               itemCount: controller.stations.length,
    //               itemBuilder: (context, index) {
    //                 final airports = controller.stations[index];
    //                 return Row(
    //                   crossAxisAlignment: CrossAxisAlignment.center,
    //                   children: [
    //                     SizedBox(width: 10,),
    //                     Icon(Icons.train, color: Colors.white,size: 17,),
    //                     SizedBox(width: 20,),
    //                     Column(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                       Text(
    //                            airports["name"]!,
    //                            style: const TextStyle(color: Colors.white),
    //                          ),
    //                 Text(
    //                      airports["code"]!,
    //                     style: const TextStyle(color: Colors.grey),
    //                    ),
    //                       ],
    //                     )
    //                   ],
    //                 );
    //
    //
    //                 //   ListTile(
    //                 //   leading: Icon(Icons.train, color: Colors.white),
    //                 //   title: Text(
    //                 //     station["name"]!,
    //                 //     style: const TextStyle(color: Colors.white),
    //                 //   ),
    //                 //   subtitle: Text(
    //                 //     station["code"]!,
    //                 //     style: const TextStyle(color: Colors.grey),
    //                 //   ),
    //                 //   // onTap: () {
    //                 //   //   Get.snackbar("Selected", station["name"]!);
    //                 //   // },
    //                 // );
    //               },
    //             ),
    //           ),
    //         ],
    //       );
    //     }
    //     return SizedBox.shrink();
    //   }),
    // ),


    Obx(() =>
    controller.selectedItem.value == 0
        ? Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: Column(
            children: [
              GestureDetector(
                onTap: (){
                  showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.grey.shade900,
                      isScrollControlled: true, // makes it take custom height
                      shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero),
                      builder: (context){
                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.35, // half screen
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Drag handle
                                // Container(
                                //   width: 50,
                                //   height: 5,
                                //   margin: const EdgeInsets.only(bottom: 20),
                                //   decoration: BoxDecoration(
                                //     color: Colors.grey,
                                //     borderRadius: BorderRadius.circular(10),
                                //   ),
                                // ),

                                const Text(
                                  "SCHEDULE A RIDE",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 20),

                                // Buttons Row
                                Obx((){
                                  return  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: ()=> controller.timerSelection(0),
                                        child: Container(
                                          width: 75,
                                          height: 25,
                                          decoration: BoxDecoration(
                                              color: controller.isSelected.value==0 ? Colors.white:Colors.transparent,
                                              borderRadius: BorderRadius.circular(30),
                                              border: Border.all(color: Colors.white)

                                          ),
                                          child: Center(child: Text("ASAP",style: TextStyle(color: controller.isSelected.value==0 ? Colors.black: Colors.white,),)),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: ()=> controller.timerSelection(1),
                                        child: Container(
                                          width: 75,
                                          height: 25,
                                          decoration: BoxDecoration(
                                              color: controller.isSelected.value==1 ? Colors.white:Colors.transparent,
                                              borderRadius: BorderRadius.circular(30),
                                              border: Border.all(color: Colors.white)

                                          ),
                                          child: Center(child: Text("15 Mins",style: TextStyle(color: controller.isSelected.value==1 ?Colors.black: Colors.white,),)),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: ()=> controller.timerSelection(2),
                                        child: Container(
                                          width: 75,
                                          height: 25,
                                          decoration: BoxDecoration(
                                              color: controller.isSelected.value==2 ? Colors.white:Colors.transparent,
                                              borderRadius: BorderRadius.circular(30),
                                              border: Border.all(color: Colors.white)

                                          ),
                                          child: Center(child: Text("30 Mins",style: TextStyle(color: controller.isSelected.value==2 ?Colors.black: Colors.white,),)),
                                        ),
                                      ),

                                    ],
                                  );
                                }),


                                const SizedBox(height: 25),

                                // Date
                                const Text(
                                  "21-Jul-2025",
                                  style: TextStyle(color: Colors.white, fontSize: 16,fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 25),

                                // Time
                                const Text(
                                  "18:15",
                                  style: TextStyle(color: Colors.white, fontSize: 16,fontWeight: FontWeight.w500),
                                ),

                                const Spacer(),

                                // Confirm Button
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: () => Get.back(),
                                    child: const Text(
                                      "Confirm",
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                  );
                },
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.keyboard_double_arrow_up_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      'CONTINUE',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
              Icon(Icons.location_on, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(
                'SET LOCATION ON MAP',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
                    ],
                  ),
            ],
          ),
        )
        : SizedBox.shrink(),
    ),
  ],
)

    );
  }

  Widget textField(BuildContext context,IconData icon,String label,TextEditingController controller){
    final size =MediaQuery.of(context).size;
    return  Row(
      children: [
         Icon(icon, color: Colors.white,size: 15,),
         SizedBox(width: 4),

        /// 👇 THIS IS IMPORTANT
        SizedBox(
          height: 45,
          width: size.width*0.8,
          child: TextFormField(
            controller: controller,

            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(top: 5,left: 15),
              labelText: label,
              hintText: 'Search address',
              labelStyle:  TextStyle(
                  color: Colors.white, fontSize: 15,fontWeight: FontWeight.bold),
              hintStyle: const TextStyle(color: Colors.white38),
              suffixIcon:  IconButton(
                onPressed: ()=>controller.clear(),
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
