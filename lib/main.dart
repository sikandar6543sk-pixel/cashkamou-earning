import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Home()));

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double bal = 0;
  int watched = 0;
  bool loading = false;
  int t = 0;

  void watch(){
    if(watched >= 20){ ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Daily limit!"))); return; }
    setState((){ loading = true; t = 5; });
    Timer.periodic(Duration(seconds: 1), (timer){
      setState(()=>t--);
      if(t<=0){
        timer.cancel();
        setState((){ loading=false; bal+=10; watched++; });
      }
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("CashKamou Earning 💰"), backgroundColor: Colors.green),
      body: Padding(padding: EdgeInsets.all(20), child: Column(children: [
        Container(width: double.infinity, padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(15)), child: Column(children: [
          Text("BALANCE", style: TextStyle(color: Colors.white70)),
          Text("Rs ${bal.toInt()}", style: TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold)),
          Text("$watched / 20 Ads", style: TextStyle(color: Colors.white)),
        ])),
        SizedBox(height: 20),
        SizedBox(width: double.infinity, height: 55, child: ElevatedButton(onPressed: loading?null:watch, child: loading?Text("Wait $t sec..."):Text("Watch Ad & Earn Rs.10", style: TextStyle(fontSize: 18)))),
        SizedBox(height: 12),
        SizedBox(width: double.infinity, height: 55, child: ElevatedButton(onPressed: (){ if(bal<500){ ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Min Rs.500")) ); } else { setState(()=>bal=0); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Withdraw Sent!"))); } }, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange), child: Text("Withdraw Easypaisa"))),
      ])),
    );
  }
}
      
    
  

