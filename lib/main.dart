import 'package:flutter/material.dart';
import 'racoh_theta_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final RacohThetaService _racohThetaService = RacohThetaService();
  final TextEditingController _ipAddressTextController = TextEditingController(text: '192.168.1.1');

  @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text('Flutter Demo Home Page'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('You have pushed the button this many times:'),
              SizedBox(height: 10,),
              TextFormField(
                controller: _ipAddressTextController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an IP address';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () => _racohThetaService.connect(_ipAddressTextController.text), 
                child: const Text('Check camera')
              ),
              SizedBox(height: 10,),
              ElevatedButton(
                onPressed: () => _racohThetaService.takePicture(), 
                child: const Text('Do photo')
              )
            ],
          ),
        ),
      );
    }
}
