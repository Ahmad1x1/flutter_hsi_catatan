import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/tokens.dart';

class NoteDetailPage extends StatefulWidget {
  const NoteDetailPage({super.key});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final _titleC = TextEditingController();
  final _bodyC  = TextEditingController();

  final _titleFocus = FocusNode();
  final _bodyFocus  = FocusNode();

  Timer? _debounce;
  String? _lastEdited;          // null = belum tampil
  bool _finished = false;       // status selesai

  // ==== Utils ====
  String _formatNow() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(now.hour)}.${two(now.minute)}';
  }

  void _onUserTyping() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      setState(() => _lastEdited = _formatNow());
    });
  }

  void _markEditedNow() {
    _debounce?.cancel();
    setState(() => _lastEdited = _formatNow());
  }

  @override
  void initState() {
    super.initState();
    _titleFocus.addListener(() {
      if (!_titleFocus.hasFocus) _markEditedNow();
    });
    _bodyFocus.addListener(() {
      if (!_bodyFocus.hasFocus) _markEditedNow();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleC.dispose();
    _bodyC.dispose();
    _titleFocus.dispose();
    _bodyFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: AppTokens.ink900,
        titleSpacing: 0,
        leading: const BackButton(),
        title: const Text('Back'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: Colors.amber, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _titleC,
                      focusNode: _titleFocus,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                        border: InputBorder.none,
                        isDense: true,
                      ),
                      style: Theme.of(context).textTheme.titleLarge,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => _onUserTyping(),
                      onEditingComplete: _markEditedNow,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: TextField(
                  controller: _bodyC,
                  focusNode: _bodyFocus,
                  decoration: const InputDecoration(
                    hintText: 'Start writing your note...',
                    border: InputBorder.none,
                    alignLabelWithHint: true,
                  ),
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  maxLines: null,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
                  onChanged: (_) => _onUserTyping(),
                  onEditingComplete: _markEditedNow,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppTokens.ink200)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Last edited on ${_lastEdited ?? '—'}',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppTokens.ink500),
                ),
              ),
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: AppTokens.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                    ),
                  ),
                  onPressed: _openMenu,
                  child: const Icon(Icons.more_horiz),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return _NoteActionSheet(
          finished: _finished,
          onToggleFinished: () {
            // Toggle status + SET TIMESTAMP SEKARANG
            setState(() {
              _finished = !_finished;
              _lastEdited = _formatNow();
            });
            Navigator.pop(context);
          },
          onDelete: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        );
      },
    );
  }
}

class _NoteActionSheet extends StatelessWidget {
  const _NoteActionSheet({
    required this.finished,
    required this.onToggleFinished,
    required this.onDelete,
  });

  final bool finished;
  final VoidCallback onToggleFinished;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
                color: AppTokens.ink500,
              ),
            ],
          ),
          ListTile(
            leading: Icon(
              finished ? Icons.check_circle : Icons.check,
              color: Colors.black87,
            ),
            title: Text(finished ? 'Unmark as Finished' : 'Mark as Finished'),
            onTap: onToggleFinished,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Color(0xFFD32F2F)),
            title: const Text('Delete Note', style: TextStyle(color: Color(0xFFD32F2F))),
            onTap: onDelete,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
