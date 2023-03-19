import 'package:answerable/constants/constants.dart';
import 'package:answerable/constants/loader.dart';
import 'package:answerable/functionalities/authentication.dart';
import 'package:answerable/functionalities/knowledge_base.dart';
import 'package:answerable/functionalities/question_arguments.dart';
import 'package:flutter/material.dart';

class AskQuestion extends StatefulWidget {
  static const String id = '/ask_question';
  final QuestionArguments questionArguments;
  const AskQuestion({Key? key, required this.questionArguments})
      : super(key: key);

  @override
  State<AskQuestion> createState() => _AskQuestionState();
}

class _AskQuestionState extends State<AskQuestion> {
  final TextEditingController questionController = TextEditingController();
  final AuthenticationLogic _authenticationLogic = AuthenticationLogic();
  final KnowledgeBaseLogic _knowledgeBaseLogic = KnowledgeBaseLogic();
  bool loading = false;

  String? answer;
  double? score;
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
              const Center(
                child: Text(
                  'Query Knowledge Base',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              RichText(
                text: TextSpan(
                  text: 'Knowledge Base: ',
                  style: const TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                      text: widget.questionArguments.kbName,
                      style: const TextStyle(
                        fontSize: 22.0,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                ),
                child: TextFormField(
                  controller: questionController,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.send_outlined,
                        color: Colors.blueAccent,
                      ),
                      onPressed: () async {
                        setState(() {
                          loading = true;
                        });
                        var result =
                            await _knowledgeBaseLogic.queryKnowledgeBase(
                                kbId: widget.questionArguments.kbId,
                                question: questionController.text,
                                context: context);
                        setState(() {
                          answer = result['answer'];
                          score = result['score'];
                          loading = false;
                        });
                      },
                    ),
                    hintText: 'Question',
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                      ),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              loading == true
                  ? const Loader()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Answer',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        if (answer != null)
                          Card(
                            elevation: 10,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              child: Text(
                                answer!,
                                textAlign: TextAlign.justify,
                              ),
                            ),
                          ),
                        const Text(
                          'Score',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        if (score != null)
                          Card(
                            elevation: 10,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              child: Text(
                                score!.toString(),
                                textAlign: TextAlign.justify,
                              ),
                            ),
                          ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
