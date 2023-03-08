import 'package:flutter/material.dart';
import 'package:file_icon/file_icon.dart';

class DocumentTile extends StatelessWidget {
  final String fileName;
  const DocumentTile({Key? key, required this.fileName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      elevation: 10,
      child: ListTile(
        leading: FileIcon(
          fileName,
          size: 36,
        ),
        title: Text(fileName, maxLines: 1, overflow: TextOverflow.ellipsis,),
        textColor: Colors.black,
        trailing: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.delete_outline,
          ),
        ),
      ),
    );
  }
}
