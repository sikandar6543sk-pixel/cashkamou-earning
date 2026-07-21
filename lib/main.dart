import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(CashKamouApp());

class CashKamouApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CashKamouHome());
  }
}

class CashKamouHome extends StatefulWidget {
  @override
  _CashKamouHomeState createState() => _CashKamouHomeState();
}

class _CashKamouHomeState extends State<CashKamouHome> {
  double balance = 0;
  int adsWatched = 0;
  int dailyLimit = 20;
  bool isLoading = false;
  int timer = 0;

  void watchAd(){
    if(adsWatched >= dailyLimit){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Daily limit! Kal aao")));
      return;
    }
    setState((){isLoading=true; timer=5;});
    Timer.periodic(Duration(seconds: 1), (t){
      setState(()=>timer--);
      if(timer<=0){
        t.cancel();
        setState((){isLoading=false; balance+=10; adsWatched++;});
        showDialog(context: context, builder: (_)=>AlertDialog(
          title: Text("Mubarak ho! 💰"),
          content: Text("Rs.10 mil gaye! Balance Rs.${balance.toInt()}"),
          actions: [TextButton(onPressed: ()=>Navigator.pop(context), child: Text("OK"))],
        ));
      }
    });
  }

  void withdraw(){
    if(balance<500){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Min Rs.500! Abhi Rs.${balance.toInt()} hai")));
      return;
    }
    showDialog(context: context, builder: (_)=>AlertDialog(
      title: Text("Easypaisa Withdraw"),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(decoration: InputDecoration(labelText: "Easypaisa Number", border: OutlineInputBorder())),
        SizedBox(height:10),
        Text("24 ghante me paise ayenge!", style: TextStyle(color: Colors.green)),
      ]),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context), child: Text("Cancel")),
        ElevatedButton(onPressed: (){setState(()=>balance=0); Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Request Sent!")) );}, child: Text("Withdraw")),
      ],
    ));
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFFF1F8E9),
      appBar: AppBar(title: Text("CashKamou - Real Earning 💰", style: TextStyle(fontWeight: FontWeight.bold)), backgroundColor: Color(0xFF00A651), centerTitle: true),
      body: Padding(padding: EdgeInsets.all(16), child: Column(children: [
        Container(width: double.infinity, padding: EdgeInsets.all(20), decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF00A651), Color(0xFF007A3B)]), borderRadius: BorderRadius.circular(20)), child: Column(children: [
          Text("TOTAL BALANCE", style: TextStyle(color: Colors.white70)),
          Text("Rs. ${balance.toInt()}", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
          Text("$adsWatched / $dailyLimit Ads Today", style: TextStyle(color: Colors.white)),
        ])),
        SizedBox(height: 20),
        Container(height: 50, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)), child: Center(child: Text("AdMob Banner - Earning ON"))),
        SizedBox(height: 20),
        SizedBox(width: double.infinity, height: 60, child: ElevatedButton(onPressed: isLoading?null:watchAd, style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF00A651), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), child: isLoading?Text("Loading $timer sec...", style: TextStyle(color: Colors.white, fontSize: 18)):Text("Watch Ad & Earn Rs.10 💸", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)))),
        SizedBox(height: 12),
        SizedBox(width: double.infinity, height: 60, child: ElevatedButton(onPressed: withdraw, style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[700], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), child: Text("Withdraw Easypaisa / JazzCash 🏦", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
        SizedBox(height: 20),
        Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Text("1 Ad = Rs.10 | Roz 20 Ads = Rs.200 | Min Withdraw Rs.500 | Real AdMob ID baad me laga denge")),
      ])),
    );
  }
}
