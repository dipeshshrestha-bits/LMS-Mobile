// SizedBox(height: 150,),
//           Padding(
//             padding: const EdgeInsets.only(right: 20,left: 20),
//             child: Image.asset(Data[index]['image'],height: 300,width: 200,),
//           ),
//            SizedBox(height: 0,),
//           Text(Data[index]['title'],style: TextStyle(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 25,height: 1),),
//           Text(Data[index]['subtitle'],style: TextStyle(color: Colors.blue,fontWeight: FontWeight.w400,fontSize: 25,height: 1),),
//           SizedBox(height:60,),
//           Padding(
//             padding: const EdgeInsets.only(right: 8,left: 8),
//             child: Text(Data[index]['description'],style: TextStyle(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16), textAlign: TextAlign.center,),
//           ),

//             SizedBox(height: 190,),

//           Padding(
//             padding: const EdgeInsets.only(left: 15,right: 15),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // CircleAvatar(
//                 //   radius: 20,
//                 //   child: IconButton(onPressed:previousPage , icon: Icon(Icons.arrow_back)),
//                 // ),
//                 InkWell(
//                   onTap: () {
//                     setState(() {
//                       index = Data.length -1; //directly jump to last page of onBoarding
//                     });
//                   },
//                   child: Text("Skip",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400),)),
            
            
//                 //  CircleAvatar(
//                 //   radius: 20,
//                 //   child:IconButton(onPressed:nextPage , icon: Icon(Icons.arrow_forward)),
//                 // )
            
//                  InkWell(
//                   onTap: nextPage,
//                    child: Row(
//                      children: [
//                        Text("Next",style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400),),
//                        Icon(Icons.arrow_forward,color: Colors.blue,)
//                      ],
//                    ),
//                  ),
//               ]
//             ),
//           ),