import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/custom_button.dart';
import 'package:answerable/constants/custom_snackbar.dart';
import 'package:answerable/constants/custom_textfield.dart';
import 'package:answerable/constants/loader.dart';
import 'package:answerable/functionalities/authentication.dart';
import 'package:answerable/functionalities/edit_arguments.dart';
import 'package:answerable/functionalities/knowledge_base.dart';
import 'package:file_icon/file_icon.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class EditKnowledgeBase extends StatefulWidget {
  static const String id = '/editkb';
  final EditArguments arguments;

  const EditKnowledgeBase({
    Key? key,
    required this.arguments,
  }) : super(key: key);

  @override
  State<EditKnowledgeBase> createState() => _EditKnowledgeBaseState();
}

class _EditKnowledgeBaseState extends State<EditKnowledgeBase> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController kbNameController =
      TextEditingController(text: widget.arguments.kbName);
  late TextEditingController descriptionController =
      TextEditingController(text: widget.arguments.kbDescription);
  final TextEditingController fileNameController = TextEditingController();
  final AuthenticationLogic _authenticationLogic = AuthenticationLogic();
  final KnowledgeBaseLogic _knowledgeBaseLogic = KnowledgeBaseLogic();

  List<Map<String, String>> documents = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    documents = widget.arguments.documents;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    kbNameController.dispose();
    descriptionController.dispose();
    fileNameController.dispose();

  }

  bool loading = false;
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
                key: _editFormKey,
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
                      CustomButton(
                        text: 'Upload File',
                        onPressed: () async {
                          FilePickerResult? result =
                              await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowedExtensions: ['pdf', 'doc', 'txt'],
                          );
                          if (result != null) {
                            File file = File(result.files.single.path!);
                            setState(() {
                              loading = true;
                            });
                            var docs = await _knowledgeBaseLogic.createDocument(
                                fileName: fileNameController.text,
                                filePath: file.path,
                                context: context,
                                documents: documents);
                            setState(() {
                              documents = docs;
                              loading = false;
                              fileNameController.clear();
                            });
                          } else {
                            showSnackbar(context, 'No file selected!!!');
                          }
                        },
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
              loading == true
                  ? const Loader()
                  : ListView.builder(
                      itemCount: documents.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          elevation: 10,
                          child: ListTile(
                            leading: FileIcon(
                              documents[index]['fileName']!,
                              size: 36,
                            ),
                            title: Text(
                              documents[index]['fileName']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            textColor: Colors.black,
                            trailing: IconButton(
                              onPressed: () {
                                setState(() {
                                  documents.removeAt(index);
                                });
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                              ),
                            ),
                          ),
                        );
                      }),
              const SizedBox(
                height: 20,
              ),
              CustomButton(
                text: 'Submit',
                onPressed: () {
                  _knowledgeBaseLogic.editKnowledgeBaseById(
                    kbId: widget.arguments.kbId,
                    kbName: kbNameController.text,
                    kbDescription: descriptionController.text,
                    context: context,
                    documents: documents,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
