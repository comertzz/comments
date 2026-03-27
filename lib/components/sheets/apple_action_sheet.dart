import 'package:flutter/cupertino.dart';

class AppleActionSheet {
  static void show({
    required BuildContext context,
    required String title,
    String? message,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        message: message != null ? Text(message) : null,
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            onPressed: (){
              Navigator.pop(context);
              onEdit();
            },
            child: const Text('Edit',style: TextStyle(color: CupertinoColors.link),),
          ),
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: (){
              Navigator.pop(context);
              onDelete();
            },
            child: const Text('Delete', style: TextStyle(color: CupertinoColors.systemRed),),
            
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
      ),
    );
  }
}
