import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class StudApi extends StatefulWidget {
  const StudApi({super.key});

  @override
  State<StudApi> createState() => _StudApiState();
}

class _StudApiState extends State<StudApi> {
  
  Future<void> getuser()async
  {
    http.Response response = await http.get(Uri.parse("")); 
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
    );
  }
}
