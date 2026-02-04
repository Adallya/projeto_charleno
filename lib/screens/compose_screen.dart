import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/message.dart';
import '../providers/messages_provider.dart';

class ComposeScreen extends StatefulWidget {
  final Message? messageToEdit;

  const ComposeScreen({super.key, this.messageToEdit});

  @override
  State<ComposeScreen> createState() => _ComposeScreenState();
}

class _ComposeScreenState extends State<ComposeScreen> {
  final _contentController = TextEditingController();
  final _authorController = TextEditingController(text: 'Usuário'); // Default user
  bool _isPosting = false;

  @override
  void initState() {
    super.initState();
    if (widget.messageToEdit != null) {
      _contentController.text = widget.messageToEdit!.content;
      _authorController.text = widget.messageToEdit!.author;
    }
  }

  @override
  void dispose() {
    _contentController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_contentController.text.trim().isEmpty) return;

    setState(() {
      _isPosting = true;
    });

    try {
      final provider = Provider.of<MessagesProvider>(context, listen: false);
      
      if (widget.messageToEdit != null) {
        await provider.editMessage(
          widget.messageToEdit!.id,
          _contentController.text,
        );
      } else {
        await provider.addMessage(
          _contentController.text,
          _authorController.text,
        );
      }
      
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(widget.messageToEdit != null ? 'Recado atualizado!' : 'Recado enviado!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isPosting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: _isPosting || _contentController.text.isEmpty 
                  ? null 
                  : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
              ),
              child: _isPosting 
                ? const SizedBox(
                    width: 20, 
                    height: 20, 
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                  )
                : Text(widget.messageToEdit != null ? 'Atualizar' : 'Tweetar'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      TextField(
                        controller: _contentController,
                        autofocus: true,
                        maxLines: null,
                        decoration: const InputDecoration(
                          hintText: 'O que está acontecendo?',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                        style: const TextStyle(fontSize: 18),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
