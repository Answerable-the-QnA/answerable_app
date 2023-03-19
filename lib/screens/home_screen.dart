import 'package:answerable/constants/loader.dart';
import 'package:answerable/functionalities/authentication.dart';
import 'package:answerable/functionalities/edit_arguments.dart';
import 'package:answerable/functionalities/knowledge_base.dart';
import 'package:answerable/functionalities/question_arguments.dart';
import 'package:answerable/screens/ask_question.dart';
import 'package:answerable/screens/createkb.dart';
import 'package:answerable/screens/editkb.dart';
import 'package:file_icon/file_icon.dart';
import 'package:flutter/material.dart';
import 'package:answerable/constants/constants.dart';
import 'package:dotted_border/dotted_border.dart';

class HomeScreen extends StatefulWidget {
  static const String id = '/home';
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthenticationLogic _authenticationLogic = AuthenticationLogic();
  final KnowledgeBaseLogic _knowledgeBaseLogic = KnowledgeBaseLogic();

  List? knowledgeBases;

  void getKnowledgeBases() async {
    knowledgeBases =
        await _knowledgeBaseLogic.retrieveKnowledgeBases(context: context);
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getKnowledgeBases();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: GlobalVariables.appBarGradient,
          ),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              alignment: Alignment.topLeft,
              child: Image.asset(
                'assets/images/logo.png',
                width: 100,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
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
              GestureDetector(
                onTap: () async {
                  bool? created = await Navigator.pushNamed<dynamic>(
                      context, CreateKnowledgeBase.id);
                  if (created != null) {
                    getKnowledgeBases();
                  }
                },
                child: DottedBorder(
                  borderType: BorderType.RRect,
                  dashPattern: const [10, 4],
                  radius: const Radius.circular(10),
                  strokeCap: StrokeCap.round,
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const <Widget>[
                        Icon(
                          Icons.add_outlined,
                          size: 40,
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                          'Create New Knowledge Base',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              const Text(
                'Your Knowledge Base(s)',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              knowledgeBases == null
                  ? const Loader()
                  : ListView.builder(
                      itemCount: knowledgeBases!.length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          elevation: 10,
                          child: Theme(
                            data: ThemeData()
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              leading: FileIcon(
                                '.txt',
                                size: 36,
                              ),
                              title: Text(knowledgeBases![index]['title']),
                              textColor: Colors.black,
                              iconColor: Colors.black,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        Navigator.pushNamed(
                                            context, AskQuestion.id,
                                            arguments: QuestionArguments(
                                                knowledgeBases![index]['_id'],
                                                knowledgeBases![index]
                                                    ['title']));
                                      },
                                      icon: const Icon(
                                          Icons.question_answer_outlined),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        var knowledgeBase =
                                            await _knowledgeBaseLogic
                                                .getKnowledgeBaseById(
                                                    context: context,
                                                    kbId: knowledgeBases![index]
                                                        ['_id']);
                                        String kbId = knowledgeBase['_id'];
                                        String kbName = knowledgeBase['title'];
                                        String kbDescription =
                                            knowledgeBase['description'];
                                        List<Map<String, String>> documents =
                                            [];
                                        for (int i = 0;
                                            i < knowledgeBase['content'].length;
                                            i++) {
                                          documents.add({
                                            'id': knowledgeBase['content'][i]
                                                ['_id'],
                                            'fileName': knowledgeBase['content']
                                                [i]['name'],
                                          });
                                        }
                                        bool? edited =
                                            await Navigator.pushNamed<dynamic>(
                                                context, EditKnowledgeBase.id,
                                                arguments: EditArguments(
                                                    kbId,
                                                    kbName,
                                                    kbDescription,
                                                    documents));
                                        if (edited != null) {
                                          getKnowledgeBases();
                                        }
                                      },
                                      icon: const Icon(Icons.edit_outlined),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        _knowledgeBaseLogic
                                            .deleteKnowledgeBaseById(
                                                kbId: knowledgeBases![index]
                                                    ['_id'],
                                                context: context);
                                        getKnowledgeBases();
                                      },
                                      icon: const Icon(Icons.delete_outline),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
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
