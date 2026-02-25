import 'package:flutter/material.dart';
import 'package:simple_store_app1/core/network/api_service.dart';
import 'package:simple_store_app1/store_app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
   ApiService();
  runApp(const StoreApp());
}


