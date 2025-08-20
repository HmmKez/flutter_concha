import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prelim App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // mo track sa currently selected tab

  // pages
  static const List<Widget> _pages = <Widget>[
    Center(child: Text('Steps in setting up the environment for Flutter/Dart application:\n1. Download the FlutterSDK\n2. Extract the downloaded file to a desired folder.\n3. Open the file and locate "bin". Open it with terminal.\n4. In terminal, the steps are as follows; pwd.\n5. do; gedit .bas .bashrc ; and go to the lowest part and insert export PATH=(path). And save.\n6. If no gedit, you can use; nano ~/.bashrc ; go to the lowest and insert the export PATH=(path), and save it. Exit out of nano and type source ~/.bashrc\n7. Now you can test if successful by typing; flutter doctor ;\n\nSteps in creating a new Flutter application:\n1. Open terminal and create a new directory; mkdir proj_folder.\n2. Then create your flutter application; flutter create proj_name ; .\n3. Once the downloading has finished type; cd proj_name ; and you can run the app with ; flutter run ; you can edit the code using ; code . ;\n4. That is all!', style: TextStyle(fontSize: 25))),
    Center(child: Text('The difference between flutter and dart is that flutter is a UI framework and Dart is the programming language behind flutter.' , style: TextStyle(fontSize: 25))),
  ];


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prelim App'),
        backgroundColor: Colors.blue,
      ),
      body: _pages[_selectedIndex], // display
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.cyan[900],
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex, // highlight the current tab
        selectedItemColor: Colors.white, // color for selected item
        onTap: _onItemTapped, // function to call on tap
      ),
    );
  }
}










// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Web Example',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyHomePage(),
//     );
//   }
// }

// class MyHomePage extends StatelessWidget {
//   const MyHomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Prelim App!'),
//       ),
//       body: const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Text(
//               'This is a simple Flutter webpage.',
//               style: TextStyle(fontSize: 24),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: null, // Example: Add functionality here
//               child: Text('Click Me!'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

























// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());


//   // // here we have values that i have declared and initialized
//   // int num = 5;
//   // double numfloat = 5.0;
//   // String text = "Hello";
//   // bool isTrue = false;


//   // // me declaring and initializing a list and printing them using a for loop
//   // List list1 = ["Apple","Bottom","Jeans"];
//   // for (int i = 0; i < list1.length; i++){
//   //   print("List [$i]: $list1[$i]");
//   // }

//   // // the for loop will continuosly perform until the condition is false
//   // for (int i = 1; i <= 5; i++){
//   //   print("For Loop Number $i");
//   // }

//   // // the while loop will continuosly perform until the condition is false
//   // int count = 1;
//   // while (count <= 5){
//   //   print("While Number $count");
//   //   count++;
//   // }


//   // // the final is a keyword for a value that is constant and is runtime
//   // final value = "boom";

//   // // the const is a keyword for a value that is also constant but is on compile time
//   // const value2 = "panis";
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }
