
import 'package:flutter105/reset_password_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  TextEditingController emailController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //main Axis Alignment (y)
            // cross Axis Alignment (x)
            Text(
              "Login",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            //=== Email ===\\
            SizedBox(height: 32),
            Text("Your Email"),
            TextFormField(),
            //=== Password ===\\
            SizedBox(height: 32),
            Text("Your Password"),
            TextFormField(),

            Row(
              children: [
                Text(
                  "Wrong Password",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(217, 217, 217, 1),
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> ResetPasswordScreen()));
                  },
                  child: Text(
                    "Forget Password?",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color.fromRGBO(100, 141, 219, 1),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            Center(
              child: InkWell(
                onTap: (){
                  print ("Login is Successfully");
                },
                child: Container(
                  width: 376,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(100, 141, 219, 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              width: 376,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Color.fromRGBO(225, 225, 225, 1),
                  width: 2
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: [
                  Image.asset("assets/images/apple.png"),
                  Text("Login with Apple", style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),)
                ],
              ),
            ),
            SizedBox(
              height: 16,
            ),
            Container(
              width: 376,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: Color.fromRGBO(225, 225, 225, 1),
                    width: 2
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: [
                  Image.asset("assets/images/google.png"),
                  Text("Login with Google", style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),)
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don’t have an account?"),
                TextButton(onPressed: (){}, child: Text("Sign Up", style: TextStyle(
                  color: Color.fromRGBO(100, 141, 219, 1),

                ),))
              ],
            ),

          ],
        ),
      ),
    );
  }
}
