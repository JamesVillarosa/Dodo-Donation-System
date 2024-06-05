import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:image_picker/image_picker.dart';

class FileUploadButton extends StatefulWidget {
  final File fileUploaded;
  final Function setFileUploaded;

  const FileUploadButton(
      {Key? key, required this.fileUploaded, required this.setFileUploaded})
      : super(key: key);

  @override
  _FileUploadButtonState createState() => _FileUploadButtonState();
}

class _FileUploadButtonState extends State<FileUploadButton> {
  Future<void> _pickFile() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 50);

      setState(() {
        if (pickedFile != null) {
          widget.setFileUploaded(File(pickedFile.path));
        } else {
          print('No file selected.');
        }
      });
    } catch (e) {
      print('Error picking file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            height: 75,
            child: GestureDetector(
              onTap: _pickFile,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    border: DashedBorder.fromBorderSide(
                        dashLength: 6,
                        side: BorderSide(color: Color(0xFF44CD7B), width: 3)),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: widget.fileUploaded.path != "/"
                          ? [
                              Expanded(
                                // Wrap Text with Expanded
                                child: Text(
                                  widget.fileUploaded.path.split('/').last,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF44CD7B),
                                    fontWeight: FontWeight.normal,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ]
                          : const [
                              Icon(
                                Icons.upload,
                                color: Color(0xFF44CD7B),
                              ),
                              Text(
                                "Upload File",
                                style: TextStyle(
                                  color: Color(0xFF44CD7B),
                                  fontWeight: FontWeight.normal,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20.0),
        ],
      ),
    );
  }
}
