import 'package:flutter/material.dart';


void main(){
  runApp(HomePage());
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
      
            Row(
              children: [
                Text("Home Page"),
                
              ],
            ),
      
            Row(
              children: [
                Text("About Page"),
              ],
            ),

            Row(
              children: [
                Text("Contacts Page"),
              ],
            ),
      
          ],
        ),
      ),
    );
  }
}