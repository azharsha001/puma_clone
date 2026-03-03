import 'package:flutter/material.dart';

class Sports extends StatelessWidget {
  const Sports({super.key});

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
                  Text('SHOP ALL SPORTS',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(width: 96,),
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
                Text('RUNNING',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('TRAINING',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('CRICKET',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('FOOTBALL',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('BASEBALL',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
                    height: 75,width: 70,child: Image.asset("assets/images/logo2.png",fit: BoxFit.contain,),
                  ),
                  SizedBox(width: 10,),
                  Text('BADMINTON',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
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
