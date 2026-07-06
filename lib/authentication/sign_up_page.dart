import 'package:flutter/material.dart';
import 'package:ui_app/authentication/log_in_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  
  
  bool isVisible = true;
  bool isVisible1 = true;

  
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Padding(padding: EdgeInsets.all(20),

        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: "Enter Your Name",
                prefixIcon: Icon(Icons.person_2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Enter The Email",
                prefixIcon: Icon(Icons.email_sharp),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)
                )
              ),
            ),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Enter Phone Number",
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)
                )
              ),
            ),
            TextFormField(
              obscureText: isVisible,
              decoration: InputDecoration(
                hintText: "Enter the Password",
                prefixIcon: Icon(Icons.security),
                suffixIcon: IconButton(onPressed: (){
                  setState(() {
                    isVisible = !isVisible;
                  });
                }, icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)

                )
              ),
            ), TextFormField(
              obscureText: isVisible1,
              decoration: InputDecoration(
                hintText: "Confirm the Password",
                prefixIcon: Icon(Icons.security),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isVisible1 = !isVisible1;
                    });
                  }, icon: Icon(isVisible1 ? Icons.visibility : Icons.visibility_off)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)

                )
              ),
            ),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  onPressed: (){}, child: Text("Sign Up",style: TextStyle(
                fontSize: 20,
                color: Colors.black,

              ),)),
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


                Text("Continue with"),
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
                  Text("Already have an account :"),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>LogInPage()));
                  }, child: Text("Login",style: TextStyle(
                    fontSize: 17,
                    color: Colors.teal,)
                  ),

                  ),
                ],
            ),
          ],

        ),
      ) ,
    );
  }
}
