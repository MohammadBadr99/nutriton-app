import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nutrition/controllers/functions.dart' as functions;
import 'package:nutrition/models/userDetails.dart';

class Details extends StatefulWidget {
  const Details({Key? key}) : super(key: key);

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  // ignore: prefer_typing_uninitialized_variables
  Userdetails _userdetails = Userdetails();
  final TextEditingController _gender = TextEditingController();
  final TextEditingController _age = TextEditingController();
  final TextEditingController _weight = TextEditingController();
  final TextEditingController _height = TextEditingController();
  bool isFormFilled = false;
  final GlobalKey<FormState> formState = GlobalKey();
  String selectedGender = '';

  @override
  void initState() {
    super.initState();
    _gender.addListener(checkFormFilled);
    _age.addListener(checkFormFilled);
    _weight.addListener(checkFormFilled);
    _height.addListener(checkFormFilled);
  }

  void checkFormFilled() {
    setState(() {
      isFormFilled =
          _gender.text.isNotEmpty &&
          _age.text.isNotEmpty &&
          _weight.text.isNotEmpty &&
          _height.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _gender.dispose();
    _age.dispose();
    _weight.dispose();
    _height.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed("screen1");
            },
            color: Colors.black,
            icon: const Icon(Icons.arrow_back_ios),
            iconSize: 20,
          ),
          title: Text(
            "Enter your details",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        body: Form(
          key: formState,
          child: Container(
            color: Colors.grey[300],
            child: ListView(
              children: [
                Divider(height: 30, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40),
                  child: Text(
                    "Gender",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Divider(height: 15, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40, right: 40),
                  child: TextFormField(
                    validator: (value) => functions.validators(value),
                    controller: _gender,
                    readOnly: true, // Prevent manual input
                    decoration: InputDecoration(
                      labelText: 'Choose your gender',
                      border: OutlineInputBorder(),
                      suffixIcon: PopupMenuButton<String>(
                        icon: Icon(Icons.arrow_drop_down),
                        onSelected: (String value) {
                          setState(() {
                            selectedGender = value;
                            _gender.text = value;
                          });
                        },
                        itemBuilder: (BuildContext context) =>
                            <PopupMenuEntry<String>>[
                              const PopupMenuItem<String>(
                                value: 'Male',
                                child: Text('Male'),
                              ),
                              const PopupMenuItem<String>(
                                value: 'Female',
                                child: Text('Female'),
                              ),
                            ],
                      ),
                    ),
                  ),
                ),
                Divider(height: 30, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40),
                  child: Text(
                    "Weight",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Divider(height: 15, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40, right: 40),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    validator: (value) => functions.validators(value),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    controller: _weight,
                    readOnly: false, // Prevent manual input
                    decoration: InputDecoration(
                      labelText: 'Enter your weight',
                      border: OutlineInputBorder(),
                      suffixIcon: Container(
                        padding: EdgeInsets.only(top: 13, left: 10),
                        child: Text(
                          "Kg",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                    ),
                  ),
                ),
                Divider(height: 30, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40),
                  child: Text(
                    "Height",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Divider(height: 15, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40, right: 40),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    validator: (value) => functions.validators(value),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    controller: _height,
                    readOnly: false, // Prevent manual input
                    decoration: InputDecoration(
                      labelText: 'Enter your height',
                      border: OutlineInputBorder(),
                      suffixIcon: Container(
                        padding: EdgeInsets.only(top: 13, left: 10),
                        child: Text(
                          "Cm",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                    ),
                  ),
                ),
                Divider(height: 30, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40),
                  child: Text(
                    "Age",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Divider(height: 15, color: Colors.transparent),
                Container(
                  padding: EdgeInsets.only(left: 40, right: 40),
                  child: TextFormField(
                    validator: (value) => functions.validators(value),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    keyboardType: TextInputType.number,
                    controller: _age,
                    readOnly: false, // Prevent manual input
                    decoration: InputDecoration(
                      labelText: 'Enter your Age',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Divider(height: 30, color: Colors.transparent),
                Container(
                  alignment: Alignment.bottomCenter,
                  padding: EdgeInsets.only(bottom: 50),
                  child: SizedBox(
                    width: 327,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        isFormFilled ? () => print("Submitted") : null;
                        if (formState.currentState!.validate()) {
                          _userdetails.setGender(_gender.text);
                          _userdetails.setWeight(double.parse(_weight.text));
                          _userdetails.setHeight(double.parse(_height.text));
                          _userdetails.setAge(int.parse(_age.text));
                          Navigator.pushNamed(
                            context,
                            'screen3',
                            arguments: _userdetails.calculateCalories(
                              _gender.text,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isFormFilled
                            ? Colors.deepOrange
                            : Colors.grey,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: Theme.of(context).textTheme.titleMedium,
                        elevation: 0, // Set to 4 if you want a shadow
                      ),
                      child: Text('Next'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
