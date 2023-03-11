import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/custom_button.dart';
import 'package:answerable/constants/custom_textfield.dart';
import 'package:answerable/constants/documenttile.dart';
import 'package:answerable/functionalities/authentication.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class EditKnowledgeBase extends StatefulWidget {
  static const String id = '/editkb';
  const EditKnowledgeBase({Key? key}) : super(key: key);

  @override
  State<EditKnowledgeBase> createState() => _EditKnowledgeBaseState();
}

class _EditKnowledgeBaseState extends State<EditKnowledgeBase> {
  final _createFormKey = GlobalKey<FormState>();
  final TextEditingController kbNameController = TextEditingController(text: 'Knowledge Base 1');
  final TextEditingController descriptionController = TextEditingController(text: 'Description of Knowledge Base 1');
  final TextEditingController fileNameController = TextEditingController();
  final AuthenticationLogic _authenticationLogic = AuthenticationLogic();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: GlobalVariables.appBarGradient,
          ),
        ),
        leading: IconButton(
          onPressed: Navigator.of(context).pop,
          icon: const Icon(
            Icons.arrow_back_outlined,
            color: Colors.white,
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Answerable?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: () {
                _authenticationLogic.logOut(context);
              },
              icon: const Icon(Icons.power_settings_new_outlined),
              color: Colors.white,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Form(
                key: _createFormKey,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: <Widget>[
                      const Text(
                        'Edit Knowledge Base',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      CustomTextField(
                        controller: kbNameController,
                        hintText: 'Knowledge Base Name',
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        controller: descriptionController,
                        hintText: 'Knowledge Base Description',
                        maxLines: 5,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomTextField(
                        controller: fileNameController,
                        hintText: 'File Name',
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            width: 15,
                          ),
                          Expanded(
                            child: CustomButton(
                              text: 'Upload File',
                              onPressed: () async {
                                FilePickerResult? result =
                                await FilePicker.platform.pickFiles(
                                  type: FileType.custom,
                                  allowedExtensions: ['pdf', 'doc'],
                                );
                                if (result != null) {
                                  File file = File(result.files.single.path!);
                                  print(file);
                                } else {
                                  print("No file selected");
                                }
                              },
                            ),
                          ),
                          const SizedBox(
                            width: 30,
                          ),
                          Expanded(
                            child: CustomButton(
                              text: 'Submit',
                              onPressed: () {},
                            ),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                'Uploaded Documents',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  DocumentTile(fileName: 'abc.pdf'),
                  DocumentTile(fileName: 'abcdefghijklmopqrtuvwxyz.pdf'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
