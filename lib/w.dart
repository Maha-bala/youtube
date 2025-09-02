import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiForm extends StatefulWidget {
  @override
  _ApiFormState createState() => _ApiFormState();
}

class _ApiFormState extends State<ApiForm> {
  List<String> userTypes = [];
  String? selectedUserType;
  int isStudent = 1;
  List<Map<String, dynamic>> savedRecords = [];

  @override
  void initState() {
    super.initState();
    fetchUserTypes();
    fetchSavedRecords();
  }

  Future<void> fetchUserTypes() async {
    final response = await http.get(Uri.parse('http://92.205.109.210:8031/Test/GetUserType'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        userTypes = data.map((e) => e['userType'].toString()).toList();
        selectedUserType = userTypes.isNotEmpty ? userTypes[0] : null;
      });
    }
  }

  Future<void> submitForm() async {
    final response = await http.post(
      Uri.parse('http://92.205.109.210:8031/Test/InsertTestDtls'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'userType': selectedUserType,
        'is_student': isStudent,
      }),
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Form submitted successfully')));
      fetchSavedRecords();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Submission failed')));
    }
  }

  Future<void> fetchSavedRecords() async {
    final response = await http.get(Uri.parse('http://92.205.109.210:8031/Test/GetSavedRecord'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      setState(() {
        savedRecords = List<Map<String, dynamic>>.from(data);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('API Form + Data Handling')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedUserType,
              items: userTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) => setState(() => selectedUserType = value),
              decoration: InputDecoration(labelText: 'Select User Type'),
            ),
            SizedBox(height: 16),
            Column(
              children: [
                RadioListTile<int>(
                  title: Text('Student: True'),
                  value: 1,
                  groupValue: isStudent,
                  onChanged: (value) => setState(() => isStudent = value!),
                ),
                RadioListTile<int>(
                  title: Text('Student: False'),
                  value: 0,
                  groupValue: isStudent,
                  onChanged: (value) => setState(() => isStudent = value!),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: submitForm,
              child: Text('Submit'),
            ),
            Divider(height: 32),
            Expanded(
              child: ListView.builder(
                itemCount: savedRecords.length,
                itemBuilder: (context, index) {
                  final record = savedRecords[index];
                  return ListTile(
                    title: Text('User Type: ${record['userType']}'),
                    subtitle: Text('Is Student: ${record['is_student'] == 1 ? '1' : '0'}'),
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
