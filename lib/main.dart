import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card & Snackbar',
      home: Scaffold(
        appBar: AppBar(title: Text('Card y Snackbar')),
        body: Center(
          child: MyCardWidget(),
        ),
      ),
    );
  }
}

class MyCardWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final snackBar = SnackBar(
          content: Text('Presionaste la tarjeta'),
          duration: Duration(seconds: 2),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      },
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          width: 300,
          height: 200,
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Image.network(
                'https://picsum.photos/200',
                height: 100,
              ),
              SizedBox(height: 10),
              Text(
                'Puedes tocar',
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
