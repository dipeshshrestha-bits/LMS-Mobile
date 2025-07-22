// import 'package:flutter/material.dart';

// class SettingScreen extends StatelessWidget {
//   const SettingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<Map> setting =[
//       {
//         'icon':Icons.edit,
//         'title':"Change Password"
//       },
//       {
//         'icon':Icons.block,
//         'title':"Blocked accounts"
//       },
//       {
//         'icon':Icons.info_outline,
//         'title':"Terms of Use"
//       },
//       {
//         'icon':Icons.info_outline,
//         'title':"Privacy Policy"
//       },
//       {
//         'icon':Icons.delete,
//         'title':"Delete Account"
//       },
//     ];
//     return Scaffold(
//       appBar: AppBar(
//         iconTheme: IconThemeData(color: Colors.white),
//         backgroundColor: Colors.indigo,
        

//         title: Text("Settings", style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//       ),
//       body: Column( 
//         children: [ 
//           Expanded(
//             child: ListView.builder(
//               itemCount: setting.length,
//               itemBuilder: (context,index){
//               return InkWell(
//                 onTap: () {
//                   if(index == 0){
//                     Navigator.push(context, MaterialPageRoute(builder: (_)=>))
//                   }
                  
//                 },
//                 child: Container(
                  
//                   height: 70,
//                   width: double.maxFinite,
//                   decoration: BoxDecoration(border: Border.all(
//                     width: 0.095,
//                     color: Colors.black,
                    
//                   ),
//                   // color: Colors.red
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           SizedBox(width: 10,),
//                           Icon(setting[index]['icon'],),
//                           SizedBox(width: 10,),
//                           Text(setting[index]['title'],style: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.w400),)
//                         ],
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(right: 10),
//                         child: Icon(Icons.navigate_next,color: Colors.black,),
//                       )
//                     ],
//                   ),
//                 ),
//               );
//             }),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}