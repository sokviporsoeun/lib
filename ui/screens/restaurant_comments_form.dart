// YOUR CODE
import 'package:flutter/material.dart';

import '../../models/restaurant_comment.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackController = TextEditingController();
  int _rate = 0;


  String? validateFeedback(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your Feedback";
    }
    return null;
  }

  void onComment(){
    if (_formKey.currentState!.validate()) {
      int rate = _rate;
      String feedback = _feedbackController.text;
      RestaurantComment comment = RestaurantComment(star: rate, feedback: feedback);
      Navigator.pop<RestaurantComment>(context, comment);
    }
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Text("How Was Your Dinner?"),
            Column(
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: _rate,
                        icon: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Icon(Icons.keyboard_arrow_down),
                        ),

                        items : [
                          DropdownMenuItem(value: 0, child: Text("0")),
                          DropdownMenuItem(value: 1, child: Text("1")),
                          DropdownMenuItem(value: 2, child: Text("2")),
                          DropdownMenuItem(value: 3, child: Text("3")),
                          DropdownMenuItem(value: 4, child: Text("4")),
                          DropdownMenuItem(value: 5, child: Text("5"))
                        ],

                        onChanged: (value) => {
                          if(value != null){
                            setState(() {
                            _rate = value;
                          })
                          }
                        },
                      ),
                        
                      const SizedBox(height: 25),
                      
                      TextFormField(
                        controller: _feedbackController,
                        validator: validateFeedback,
                        decoration: InputDecoration(label: Text("Any feedback?")),
                        maxLength: 50,
                      ),

                      const SizedBox(height: 25),

                      ElevatedButton(onPressed: onComment, child: Text("Comment"))
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}