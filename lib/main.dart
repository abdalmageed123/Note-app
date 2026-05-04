import 'package:flutter/material.dart';
import 'package:project/login.dart';

void main() {
  runApp(const MyApp());
}

const primaryGreen = Color(0xFF2ECC71);
const lightGreen = Color(0xFFEAFAF1);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes & Tasks Manager',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryGreen,
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),
        fontFamily: 'Poppins',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home:LoginScreen()
      
      //  Scaffold(
      //   appBar: AppBar(),
      //   body: Padding(
      //     padding: const EdgeInsets.all(16.0),
      //     child: Container(
      //       child: Column(crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Row(
      //             children: [
      //               Text(
      //                 "Jan 28 - May 28, 2025",
      //                 style: TextStyle(
      //                   color: Color(0Xff9CA4AB),
      //                   fontSize: 14,
      //                   fontWeight: FontWeight.w500,
      //                 ),
      //               ),
      //               Spacer(),
      //               Container(
      //                 decoration: BoxDecoration(
      //                   borderRadius: BorderRadius.circular(12),
      //                 ),
      //                 child: ElevatedButton(
      //                   onPressed: () {},
      //                   style: ElevatedButton.styleFrom(
      //                     backgroundColor: Color(0XffB9C4FF),
      //                   ),
      //                   child: Row(
      //                     children: [
      //                       Text(
      //                         'Monthly',
      //                         style: TextStyle(
      //                           color: Color(0Xff1F2C37),
      //                           fontSize: 14,
      //                         ),
      //                       ),
      //                       SizedBox(width: 5),
      //                       Icon(
      //                         Icons.arrow_drop_down,
      //                         color: Color(0Xff1F2C37),
      //                         size: 18,
      //                       ),
      //                     ],
      //                   ),
      //                 ),
      //               ),
      //             ],
      //           ),
      //           Container(
      //             child: Stack(
      //               children: [
      //                 SizedBox(
      //                   width: 200,
      //                   height: 300,
      //                   child: ListView.builder(
      //                     itemCount: 5,
      //                     itemBuilder: (context, index) {
      //                       return SizedBox(height: 25,
      //                         child: Row(
      //                           children: [
      //                             Text(
      //                               "${(4 - index) * 2}k",
      //                               style: TextStyle(color: Colors.grey),
      //                             ),
      //                             SizedBox(width: 10),
      //                             Expanded(
      //                               child: Text(
      //                                 "- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - ",
      //                                 maxLines: 1,
      //                                 style: TextStyle(color: Colors.grey),
      //                               ),
      //                             ),
      //                           ],
      //                         ),
      //                       );
      //                     },
      //                   ),
      //                 ),
      //                 SizedBox(
      //                   height: 150,
      //                   child: Padding(
      //                     padding: const EdgeInsets.only(left: 30,top: 18),
      //                     child: Container(width: 175,
      //                       child: ListView.separated(
      //                         itemCount: 5,
      //                         scrollDirection: Axis.horizontal,
      //                         separatorBuilder: (context, index) {
      //                           return SizedBox(width: 10);
      //                         },
      //                         itemBuilder: (context, index) {
      //                           return Column(
      //                             children: [
      //                               Row(crossAxisAlignment: CrossAxisAlignment.end,
      //                                 children: [
      //                                   Container(decoration: BoxDecoration(
      //                                     color: Colors.blue,
      //                                     borderRadius: BorderRadiusDirectional.vertical(top: Radius.circular(10))
      //                                   ),
      //                                     height: 100,
      //                                     width: 10,
      //                                   ),
      //                                   SizedBox(width: 3),
                                                                
      //                                   Container(decoration: BoxDecoration(
                                          
      //                                     color: Colors.black,
      //                                     borderRadius: BorderRadiusDirectional.vertical(top: Radius.circular(10))
      //                                   ),
      //                                     height: 50,
      //                                     width: 10,
      //                                   ),
      //                                 ],
      //                               ),
      //                               SizedBox(height: 10,),
      //                               Text('april')
      //                             ],
      //                           );
      //                         },
      //                       ),
      //                     ),
      //                   ),
      //                 ),
      //               ],
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
  
    );
  }
}
