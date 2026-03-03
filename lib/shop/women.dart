import 'package:flutter/material.dart';

class Women extends StatelessWidget {
  const Women({super.key});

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
                Text('SHOP ALL WOMEN',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                SizedBox(width: 90,),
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
                  Text('SHOES',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 191,),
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
                  Text('CLOTHING',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 161,),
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
                  Text('ACCESSORIES',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 130,),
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
                  Text('SPORTS',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 183,),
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
                  Text('MOTORSPORT',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 128,),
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
