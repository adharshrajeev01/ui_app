import 'package:flutter/material.dart';

class WhatsappChatScreen extends StatelessWidget {
  const WhatsappChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff13181e),appBar: AppBar (
      title: Text("whatsApp"),
      backgroundColor: Color(0xff13181e),
        foregroundColor:Colors.white,
      actions: [
        Icon(Icons.qr_code_scanner_rounded),
        SizedBox(width:20,),
        Icon(Icons.camera_alt_outlined),
        SizedBox(width:20,),
        Icon(Icons.more_vert),
        SizedBox(width:20,),
      ],
    ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column (
          spacing: 15,
          children: [
            TextField(decoration: InputDecoration(
              fillColor: Color(0xFF20272B),
              filled:true,
              hintText:"Ask Meta AI or Search",
              prefixIcon: Icon(Icons.search_rounded),
              border:OutlineInputBorder(
            borderRadius: BorderRadius.circular(20)
        ),
            ),
            ),
Row(
  spacing: 15,
  children: [
    CircleAvatar(
      radius: 30,
      child: Icon(Icons.person,size:35),
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        Text("Adharsh",style: TextStyle(color : Colors.white,fontSize: 20)),
        Text("WhatsApp",style: TextStyle(color : Colors.white)),


      ],
    ),
    Spacer(),
    Column(
      children: [
        Text("3.15 AM",style: TextStyle(color: Colors.green,fontSize: 10)),
        CircleAvatar(radius: 11,
          child: Text("5"),
          backgroundColor: Colors.green,

        )
      ],
    )
  ],
),
    Row(
    spacing: 15,
    children: [
    CircleAvatar(
    radius: 30,
    child: Icon(Icons.person,size:35))])]))); }


}






