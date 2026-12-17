import 'package:material_ui/material_ui.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
  TextEditingController forgetPassController = TextEditingController();
  late bool isActive = forgetPassController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromRGBO(236, 236, 236, 1)
              ),
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 4.0),
                child: IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back_ios)),
              ),
            ),
            SizedBox(
              height: 32,
            ),
            Text("Forgot password",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,

            ),
            ),

            Text("Please enter your email to reset the password",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(152, 152, 152, 1),



              ),
            ),
            TextFormField(
              controller: forgetPassController,

            ),
            SizedBox(
              height: 16,
            ),
            Center(
              child: InkWell(
                onTap:isActive == true ? (){
                  print ("Password Rested");
                } : null,

                child: Container(
                  width: 376,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isActive == true ? Color.fromRGBO(100, 141, 219, 1) : Color.fromRGBO(100, 141, 219, 0.4),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Reset",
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



          ],
        ),
      ),
    );
  }
}
