import 'package:flutter/material.dart';
import 'package:ui_app/authentication/sign_up_page.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {


  bool isObscured = true;
  final loginkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(padding: EdgeInsets.all(20),
        child: Form(
          key: loginkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
              children: [
          TextFormField(
            validator: (String? value){
              if(value == null || value.isEmpty){
                return "Enter the Email to continue";
              }
            },
          decoration: InputDecoration(
          hintText: "Enter Your Email",
              prefixIcon: Icon(Icons.email_sharp,),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            )
          )
          ),
                TextFormField(
                  validator: (String? value){

                    if(value == null || value.isEmpty){
                      return "Enter the password to continue";
                    }
                    if(value.length < 6)
                    {
                      return "Password must be 6 character";
                    }
                  },

                  obscureText: isObscured,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    prefixIcon: Icon(Icons.security),
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        isObscured = !isObscured;

                      });
                    }, icon: Icon(isObscured ?  Icons.visibility : Icons.visibility_off)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){}, child: Text("Forget Password ?"),)
                  ],
                ),
                SizedBox(
          height: 40,
          width: double.infinity,
          child: ElevatedButton(

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: (){
              if(loginkey.currentState!.validate()){
                print("Login success");
              }
            }, child: Text("Login",style: TextStyle(
            fontSize: 20,
            color: Colors.black,
          ),
          )
                    )
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,


                ),
                Row(
                  spacing: 20,
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 3,
                      ),
                    ),
                    Text("OR"),
                    Expanded(
                      child: Divider(
                        thickness: 3,
                      ),
                    ),
                  ],
                ),
                Text("Continue with "),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 20,

                  children: [
                    Image(image: AssetImage("assets/icons/google.png")),
                    Image(image: AssetImage("assets/icons/apple.png")),
                   Image(image: AssetImage("assets/icons/fb.png")),
                  ],
                ),
                  Row(
                    children: [
                  Text("Don't have an Account:"),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpPage()));
                  }, child: Text("Sign up",style: TextStyle(
                    fontSize: 17,
                    color: Colors.teal,)
                  ),
                  ),

          ],
                  )]
              ),
        ),));



  }
}
