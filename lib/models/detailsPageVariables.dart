import 'package:flutter/material.dart';

class Detailspagevariables {
  TextEditingController _gender = TextEditingController();
  TextEditingController _age = TextEditingController();
  TextEditingController _weight = TextEditingController();
  TextEditingController _height = TextEditingController();

  void setGender(TextEditingController G) {
    _gender = G;
  }

  void setWeight(TextEditingController W) {
    _weight = W;
  }

  void setHeight(TextEditingController H) {
    _height = H;
  }

  void setAge(TextEditingController A) {
    _age = A;
  }

  TextEditingController getGender() {
    return _gender;
  }

  TextEditingController getHeight() {
    return _height;
  }

  TextEditingController getWeight() {
    return _weight;
  }

  TextEditingController getAge() {
    return _age;
  }
}
