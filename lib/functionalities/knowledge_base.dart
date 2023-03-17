import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class KnowledgeBaseLogic {
  Future<List<Map<String, String>>> createDocument(
      {required String fileName,
      required String filePath,
      required BuildContext context,
      required List<Map<String, String>> documents,
      }) async {
    Dio dio = Dio();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString('token');
    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(filePath,
            filename: fileName, contentType: MediaType('application', 'pdf')),
        "name": fileName,
      });
      Response response = await dio.post(
        '$uri/documents/create',
        data: formData,
        options: Options(
          headers: {
            'Content-Type': "multipart/form-data",
            'Authorization': "Bearer ${token!}",
          },
        ),
      );
      if (response.statusCode == 200) {
        documents.add({
          "id" : response.data['id'],
          "fileName" : fileName,
        });
        // response.data['id']
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
    return documents;
  }

  void createKnowledgeBase(
      {required String kbName,
        required String kbDescription,
        required BuildContext context,
        required List<Map<String, String>> documents,
      }) async {
    final navigator = Navigator.of(context);
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString('token');

    List<String> ids = [];
    for(int i = 0; i < documents.length; i++){
      ids.add(documents[i]["id"]!);
    }
    try {
      var kb = {
        "title" : kbName,
        "description" : kbDescription,
        "content" : ids,
      };
      http.Response response = await http.post(
        Uri.parse('$uri/knowledgebases/create'),
        body: json.encode(kb),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': "Bearer ${token!}",
        },
      );
      if (response.statusCode == 200) {
        // print(jsonDecode(response.body));
        navigator.pop(true);
        showSnackbar(context, 'Knowledge Base Created Successfully !!!');
        // response.data['id']
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
  }

  Future<List> retrieveKnowledgeBases(
      {required BuildContext context,
      }) async {
    List knowledgeBases = [];
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString('token');
      String? id = preferences.getString('userId');
      http.Response response = await http.get(
        Uri.parse('$uri/knowledgebases/byuser/${id!}'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': "Bearer ${token!}",
        },
      );
      if (response.statusCode == 200) {
        knowledgeBases = jsonDecode(response.body);

      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
    return knowledgeBases;
  }

  Future<Map<String, dynamic>> getKnowledgeBaseById(
      {required BuildContext context,
        required String kbId,
      }) async {
    Map<String,dynamic> knowledgeBase = {};
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString('token');
      http.Response response = await http.get(
        Uri.parse('$uri/knowledgebases/$kbId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': "Bearer ${token!}",
        },
      );
      if (response.statusCode == 200) {
        knowledgeBase = jsonDecode(response.body);
        // print(knowledgeBase);
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
    return knowledgeBase;
  }

  void editKnowledgeBaseById(
      {required String kbId,
        required String kbName,
        required String kbDescription,
        required BuildContext context,
        required List<Map<String, String>> documents,
      }) async {
    final navigator = Navigator.of(context);
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? token = preferences.getString('token');

    List<String> ids = [];
    for(int i = 0; i < documents.length; i++){
      ids.add(documents[i]["id"]!);
    }
    try {
      var editedKB = {
        "title" : kbName,
        "description" : kbDescription,
        "content" : ids,
      };
      http.Response response = await http.put(
        Uri.parse('$uri/knowledgebases/$kbId'),
        body: json.encode(editedKB),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': "Bearer ${token!}",
        },
      );
      if (response.statusCode == 200) {
        // print(jsonDecode(response.body));
        navigator.pop(true);
        showSnackbar(context, 'Knowledge Base Edited Successfully!!!');
        // response.data['id']
      }
    } catch (e) {
      showSnackbar(
        context,
        e.toString(),
      );
    }
  }
}
