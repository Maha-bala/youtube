import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiFormScreen extends StatefulWidget {
  const ApiFormScreen({super.key});

  @override
  State<ApiFormScreen> createState() => _ApiFormScreenState();
}

class _ApiFormScreenState extends State<ApiFormScreen> {

  String? selectedUserType;
  String? selectedUserdrop;
  int isStudent = 1; // default True
  List<String> userTypes = ["Admin","Student","Employee"];
  List<String> userSubType=["Manager","Class","Assistant"];
  List<dynamic> savedRecords = [];

  @override
  void initState() {
    super.initState();
    fetchUserTypes();
    Dropbtn();
    fetchSavedRecords();
  }

  /// Fetch Dropdown Data
  Future<void> fetchUserTypes() async {
    try {
      http.Response response = await http.get(Uri.parse("http://92.205.109.210:8031/Test/GetUserType"));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        setState(() {
          userTypes = List<String>.from(data);
          selectedUserType = userTypes.isNotEmpty ? userTypes.first : null;
        });
      } else {
        showSnack("Failed to load user types: ${response.statusCode}");
      }
    } catch (e) {
      showSnack("Error: $e");
    }
  }

  Future<void> Dropbtn() async {
    try {
      http.Response response = await http.get(Uri.parse("http://92.205.109.210:8031/Test/GetUserType"));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        setState(() {
          userSubType = List<String>.from(data);
          selectedUserdrop = userSubType.isNotEmpty ? userSubType.first : null;
        });
      } else {
        showSnack("Failed to load user types: ${response.statusCode}");
      }
    } catch (e) {
      showSnack("Error: $e");
    }
  }

  /// Submit Form
  Future<void> submitForm() async {
    if (selectedUserType == null) {
      showSnack("Please select a user type");
      return;
    }

    Map<String, dynamic> body = {
      "userType": selectedUserType,
      "userSubType":selectedUserdrop,
      "is_student": isStudent,
    };

    try {
      http.Response response = await http.post(
        Uri.parse("http://92.205.109.210:8031/Test/InsertTestDtls"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        showSnack("Form submitted successfully ✅");
        fetchSavedRecords();
      } else {
        showSnack("Failed: ${response.statusCode}, ${response.body}");
      }
    } catch (e) {
      showSnack("Error: $e");
    }
  }

  /// Fetch Saved Records
  Future<void> fetchSavedRecords() async {
    try {
      http.Response response = await http.get(Uri.parse("http://92.205.109.210:8031/Test/GetSavedRecord"));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        setState(() {
          savedRecords = data;
        });
      } else {
        showSnack("Error loading records: ${response.statusCode}");
      }
    } catch (e) {
      showSnack("Error: $e");
    }
  }

  /// SnackBar
  void showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API Form"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            DropdownButton<String>(
              value: selectedUserType,
              items: userTypes.map((type) {
                return DropdownMenuItem<String>(value: type, child: Text(type),);
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedUserType = value;
                });
              },
            ),
            SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedUserdrop,
              items: userSubType.map((e) {
                return DropdownMenuItem<String>(value: e, child: Text(e),);
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedUserdrop = value;
                });
              },
            ),

            /// Radio Buttons
            Text("Are you a student?"),


            SizedBox(height: 20),

            ElevatedButton(
              onPressed: submitForm,
              child: Text("Submit"),
            ),

            SizedBox(height: 20),
            Divider(),

            Text("Saved Records:", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: savedRecords.isEmpty
                  ? Center(child: Text("No records found"))
                  : ListView.builder(
                itemCount: savedRecords.length,
                itemBuilder: (context, index) {
                  final record = savedRecords[index];
                  return ListTile(
                    title: Text("UserType: ${record['userType']}"),
                    subtitle: Column(
                      children: [
                        Text("userSubType:${record['userSubType']}"),
                        Text("Is Student: ${record['is_student']}"),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
