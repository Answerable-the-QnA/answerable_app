import 'package:answerable/screens/ask_question.dart';
import 'package:answerable/screens/editkb.dart';
import 'package:flutter/material.dart';
import 'package:file_icon/file_icon.dart';

class KBTile extends StatelessWidget {
  const KBTile({Key? key, required this.kbName}) : super(key: key);
  final String kbName;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      elevation: 10,
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: FileIcon(
            '.pdf',
            size: 36,
          ),
          title: Text(kbName),
          textColor: Colors.black,
          iconColor: Colors.black,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AskQuestion.id);
                  },
                  icon: const Icon(Icons.question_answer_outlined),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, EditKnowledgeBase.id);
                  },
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
