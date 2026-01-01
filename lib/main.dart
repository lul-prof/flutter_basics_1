import 'package:flutter/material.dart';
import 'package:flutter_basics_1/home.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Flutter App",
      
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
          ),
          useMaterial3: true,
      ),
      home:const MyHomePage(),
      
    );
  }
}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,  
      
          title:Center(
            child: Container(
              margin: EdgeInsets.all(5.0),
              padding: EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text("Home"),
                    ],
                  ),
              
                   Column(
                    children: [
                      Text("Contacts"),
                    ],
                  ),
            
                  Column(
                    children: [
                      Text("About"),
                    ],
                  ),
            
                  Column(
                    children: [
                      Text("Logout"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          centerTitle: true,
        ),
      
      
        body:Container(
          padding: EdgeInsets.all(5.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HomePage(),
                ],
              ),
      
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
      
                  Expanded(
                    child: ListTile(
                      leading: 
                      Icon(Icons.add_alarm_rounded,
                      color: Colors.blue,
                      fontWeight: FontWeight.w800,
                      size: 40.0,
                      ),
                      trailing: Icon(Icons.ads_click),
                      tileColor: Colors.red,
                      title: Text("Hello",textAlign: TextAlign.center,),
                    ),
                  ),
                ],
              ),
       
            ],
          ),
      
          
        ),
      
        drawer: Drawer(
          child:Column(
            children: [
              DrawerHeader(child: Text("Welcome"),),
              ListTile(
                title: Text("Logout",textAlign: TextAlign.center,),
                
              ),
            ],
          ) ,),
      
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              backgroundColor: Colors.green,
              child: Icon(Icons.add_a_photo_outlined),
              onPressed: (){},
              ),
      
              SizedBox(
                height: 10.0,
              ),
              FloatingActionButton(
               backgroundColor: Colors.blue, 
              child: Icon(Icons.add_alert_outlined),
              onPressed: (){},
              ),
          ],
        ),
      
      
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(
            icon: Icon(Icons.home), label: "home"
            ),
            NavigationDestination(
            icon: Icon(Icons.person), label: "Profile"
            ),
            NavigationDestination(
            icon: Icon(Icons.login), label: "Login"
            )
            ],
            selectedIndex: 2,
            ),
      ),
    );
  }
}