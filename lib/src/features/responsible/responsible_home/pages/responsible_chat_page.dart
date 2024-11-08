import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';

import '../../../../common/widgets/custom_app_bar.dart';

class ResponsibleChatPage extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ResponsibleChatPage> {
  final List<String> messages = [];
  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    setState(() {
      messages.insert(0, _controller.text);
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'James Anderson',
        action: Padding(
          padding: const EdgeInsets.only(right: 6),
          child: Container(
            decoration: BoxDecoration(
                color: colorScheme(context).primary,
                borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Refund Order',
                style: textTheme(context)
                    .bodySmall
                    ?.copyWith(color: colorScheme(context).surface),
              ),
            ),
          ),
        ),
        onLeadingPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 15),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: colorScheme(context).secondary,
                            borderRadius: BorderRadius.circular(30)),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: SizedBox(
                              height: 25,
                              width: 25,
                              child: Image.asset(AppImages.userImage)),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.all(8.0),
                        padding: EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: SizedBox(
                          width: 200,
                          child: Text(
                            softWrap: true,
                            messages[index],
                            style: textTheme(context).bodyLarge?.copyWith(
                                // Allows text to wrap into multiple lines
                                overflow: TextOverflow.visible,
                                color: colorScheme(context).surface),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Divider(
            color: colorScheme(context).onSurface.withOpacity(0.4),
          ),
          Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  controller: _controller,
                  hint: "Enter message...",
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.send,
                      color: colorScheme(context).secondary,
                    ),
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        _sendMessage();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
