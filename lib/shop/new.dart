import 'package:flutter/material.dart';

class New extends StatelessWidget {
  const New({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: SizedBox(
              height: 80,child:Row(
                children: [
                  SizedBox(
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('FEATURED',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 160,),
                  Icon(Icons.arrow_forward_ios),
                ],
              ) ,
            ),
          ),
          Divider(),
          SizedBox(
            height: 80,child:Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/new.png",fit: BoxFit.contain,),
                ),
              ),
              SizedBox(width: 10,),
              Text('SHOP ALL NEW',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
              SizedBox(width: 118,),
              Icon(Icons.arrow_forward_ios),
            ],
          ) ,
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: SizedBox(
              height: 80,child:Row(
              children: [
                SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/fnty.jpg",fit: BoxFit.contain,),
                ),
                SizedBox(width: 10,),
                Text('NEW ARRIVALS',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 118,),
                Icon(Icons.arrow_forward_ios),
              ],
            ) ,
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: SizedBox(
              height: 80,child:Row(
              children: [
                SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/njr.jpg",fit: BoxFit.contain,),
                ),
                SizedBox(width: 10,),
                Text('SNEAKER STORE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 105,),
                Icon(Icons.arrow_forward_ios),
              ],
            ) ,
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: SizedBox(
              height: 80,child:Row(
              children: [
                SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/puma.jpg",fit: BoxFit.contain,),
                ),
                SizedBox(width: 10,),
                Text('RUNNING STORE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 105,),
                Icon(Icons.arrow_forward_ios),
              ],
            ) ,
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: SizedBox(
              height: 80,child:Row(
              children: [
                SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/voltage.jpg",fit: BoxFit.contain,),
                ),
                SizedBox(width: 10,),
                Text('TRAINING STORE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 100,),
                Icon(Icons.arrow_forward_ios),
              ],
            ) ,
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.only(left:  8.0),
            child: SizedBox(
              height: 80,child:Row(
              children: [
                SizedBox(
                 height: 75,width: 70,child: Image.asset("assets/images/city.jpg",fit: BoxFit.contain,),
                ),
                SizedBox(width: 10,),
                Text('JERSEY STORE',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 118,),
                Icon(Icons.arrow_forward_ios),
              ],
            ) ,
            ),
          ),
          Divider(),
        ],
      )
    );
  }
}
