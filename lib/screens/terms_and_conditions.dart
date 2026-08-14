import 'package:flutter/material.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(backgroundColor: Colors.redAccent,shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(30))
      ),leading: Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50)
        ),child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: Colors.grey,
          size: 18,
        ),
      ),),title: Text("Terms & Conditions",style: TextStyle(color: Colors.white),),),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
                "1. Eligibility:\n\n"
                    "The User must undertake to adhere to the eligibility to enter into a contract in view of section 11 of the Contract Act, 1872. "
                    "The User shall agree to represent and warrant that the User is at the age of 18.\n\n"

                    "2. Cancellation and refund:\n\n"
                    "A user shall not be entitled to cancel any order after it has been confirmed by the merchant. "
                    "Any cancellation made after the confirmation shall be subject to a cancellation fee up to the amount of order placed. "
                    "Such cancellation fee shall be updated in the App in the outstanding section and the user before placing the next order shall clear such outstanding.\n\n"

                    "3. Terms of services of FDP\n\n"
                    "The FDP shall make it clear that it is not either a manufacturer or a seller or distributor of food or beverages "
                    "but only places an order against the partner restaurant on behalf of the User customer pursuant..."
            )
          ],
        ),
      ),
    );
  }
}
