// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:devpulse_ai_client/devpulse_ai_client.dart';

import '../client.dart';

const _canvas = Color(0xFF0A100F);
const _panel = Color(0xFF111A17);
const _panelRaised = Color(0xFF16211D);
const _acid = Color(0xFFD3F36B);
const _muted = Color(0xFF8A9890);
const _line = Color(0xFF293630);
const _languages = [
  'Dart',
  'Python',
  'JavaScript',
  'TypeScript',
  'C++',
  'Java',
  'SQL',
];

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _titleController = TextEditingController();
  final _codeController = TextEditingController();
  final _history = <CodeReview>[];
  String _language = 'Dart';
  CodeReview? _selectedReview;
  String? _errorMessage;
  bool _isLoadingHistory = true;
  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    try {
      final reviews = await client.review.getHistory();
      if (!mounted) return;
      setState(() {
        _history
          ..clear()
          ..addAll(reviews);
        _isLoadingHistory = false;
        if (_selectedReview?.id != null) {
          final selectedId = _selectedReview!.id;
          _selectedReview = null;
          for (final review in _history) {
            if (review.id == selectedId) {
              _selectedReview = review;
              break;
            }
          }
        }
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingHistory = false;
        _errorMessage = 'Could not load review history: $error';
      });
    }
  }

  void _startNewReview() {
    setState(() {
      _titleController.clear();
      _codeController.clear();
      _language = 'Dart';
      _selectedReview = null;
      _errorMessage = null;
    });
  }

  void _selectReview(CodeReview review) {
    setState(() {
      _selectedReview = review;
      _titleController.text = review.title;
      _codeController.text = review.originalCode;
      _language = _languages.contains(review.language)
          ? review.language
          : 'Dart';
      _errorMessage = null;
    });
  }

  Future<void> _runAudit() async {
    final title = _titleController.text.trim();
    final code = _codeController.text.trim();
    if (title.isEmpty || code.isEmpty) {
      setState(() {
        _errorMessage = 'Add a review title and code before running the audit.';
      });
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
    });
    try {
      final review = await client.review.analyzeCode(
        title,
        _language,
        _codeController.text,
      );
      if (!mounted) return;
      setState(() => _selectedReview = review);
      await _loadHistory();
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _errorMessage = 'The audit could not be completed: $error',
      );
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  Future<void> _deleteReview(CodeReview review) async {
    final id = review.id;
    if (id == null) {
      setState(() => _errorMessage = 'This review does not have a saved ID.');
      return;
    }

    try {
      await client.review.deleteReview(id);
      if (!mounted) return;
      setState(() {
        _history.removeWhere((item) => item.id == id);
        if (_selectedReview?.id == id) {
          _selectedReview = null;
          _titleController.clear();
          _codeController.clear();
        }
        _errorMessage = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Review deleted')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Could not delete the review: $error');
    }
  }

  Future<void> _copyCode() async {
    final code = _selectedReview?.refactoredCode;
    if (code == null || code.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Refactored code copied')));
  }

  void _loadSample() {
    setState(() {
      _titleController.text = 'Nested search with repeated work';
      _language = 'Dart';
      _codeController.text = '''int findPair(List<int> values, int target) {
  for (var i = 0; i < values.length; i++) {
    for (var j = 0; j < values.length; j++) {
      if (i != j && values[i] + values[j] == target) {
        print('match: \${values[i]}, \${values[j]}');
        return i;
      }
    }
  }
  return -1;
}''';
      _selectedReview = null;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 1080;
        final sidebar = _HistorySidebar(
          history: _history,
          selectedId: _selectedReview?.id,
          isLoading: _isLoadingHistory,
          onNewReview: _startNewReview,
          onSelect: (review) {
            _selectReview(review);
            if (!wide) _scaffoldKey.currentState?.closeDrawer();
          },
          onDelete: _deleteReview,
        );

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: _canvas,
          drawer: wide ? null : Drawer(backgroundColor: _panel, child: sidebar),
          body: SafeArea(
            child: Row(
              children: [
                if (wide) SizedBox(width: 286, child: sidebar),
                Expanded(child: _buildWorkspace(wide)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWorkspace(bool wide) {
    return Column(
      children: [
        _WorkspaceHeader(
          compact: !wide,
          onMenu: () => _scaffoldKey.currentState?.openDrawer(),
          onNewReview: _startNewReview,
        ),
        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: _ErrorBanner(message: _errorMessage!),
          ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 22),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 10,
                        child: _InputPanel(
                          titleController: _titleController,
                          codeController: _codeController,
                          language: _language,
                          isAnalyzing: _isAnalyzing,
                          onLanguageChanged: (value) {
                            if (value != null) {
                              setState(() => _language = value);
                            }
                          },
                          onLoadSample: _loadSample,
                          onRunAudit: _runAudit,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 11,
                        child: _OutputPanel(
                          review: _selectedReview,
                          onCopyCode: _copyCode,
                        ),
                      ),
                    ],
                  )
                : ListView(
                    children: [
                      SizedBox(
                        height: 610,
                        child: _InputPanel(
                          titleController: _titleController,
                          codeController: _codeController,
                          language: _language,
                          isAnalyzing: _isAnalyzing,
                          onLanguageChanged: (value) {
                            if (value != null) {
                              setState(() => _language = value);
                            }
                          },
                          onLoadSample: _loadSample,
                          onRunAudit: _runAudit,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 650,
                        child: _OutputPanel(
                          review: _selectedReview,
                          onCopyCode: _copyCode,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _HistorySidebar extends StatelessWidget {
  const _HistorySidebar({
    required this.history,
    required this.selectedId,
    required this.isLoading,
    required this.onNewReview,
    required this.onSelect,
    required this.onDelete,
  });

  final List<CodeReview> history;
  final int? selectedId;
  final bool isLoading;
  final VoidCallback onNewReview;
  final ValueChanged<CodeReview> onSelect;
  final ValueChanged<CodeReview> onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0D1512),
        border: Border(right: BorderSide(color: _line)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 20, 28),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: _acid,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.bolt_rounded,
                    size: 23,
                    color: _canvas,
                  ),
                ),
                const SizedBox(width: 11),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DEVPULSE',
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'AI CODE REVIEW',
                      style: GoogleFonts.ibmPlexMono(
                        fontSize: 9,
                        letterSpacing: 1.3,
                        color: _muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton.icon(
                onPressed: onNewReview,
                icon: const Icon(Icons.add_rounded, size: 19),
                label: const Text('+ New Review'),
                style: FilledButton.styleFrom(
                  backgroundColor: _acid,
                  foregroundColor: _canvas,
                  textStyle: GoogleFonts.manrope(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 27, 16, 11),
            child: Row(
              children: [
                Text(
                  'RECENT AUDITS',
                  style: GoogleFonts.ibmPlexMono(
                    color: _muted,
                    fontSize: 10,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  history.length.toString().padLeft(2, '0'),
                  style: GoogleFonts.ibmPlexMono(
                    fontSize: 10,
                    color: _muted,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: _acid,
                      ),
                    ),
                  )
                : history.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'Your review trail starts here.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          color: _muted,
                          height: 1.6,
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: history.length,
                    itemBuilder: (context, index) {
                      final review = history[index];
                      final selected = review.id == selectedId;
                      return _HistoryTile(
                        review: review,
                        selected: selected,
                        onTap: () => onSelect(review),
                        onDelete: () => onDelete(review),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(17),
            child: Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: _panel,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _line),
              ),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, color: _acid, size: 18),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Private by design',
                      style: GoogleFonts.manrope(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: _acid,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.review,
    required this.selected,
    required this.onTap,
    required this.onDelete,
  });

  final CodeReview review;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Material(
        color: selected ? const Color(0xFF1B2921) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 5, 12),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 35,
                  decoration: BoxDecoration(
                    color: selected ? _acid : Colors.transparent,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? Colors.white
                              : const Color(0xFFD0D8D1),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '${review.language.toUpperCase()}  ·  ${_shortDate(review.createdAt)}',
                        style: GoogleFonts.ibmPlexMono(
                          fontSize: 9,
                          color: _muted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Delete review',
                  onPressed: onDelete,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.delete_outline_rounded, size: 17),
                  color: _muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkspaceHeader extends StatelessWidget {
  const _WorkspaceHeader({
    required this.compact,
    required this.onMenu,
    required this.onNewReview,
  });

  final bool compact;
  final VoidCallback onMenu;
  final VoidCallback onNewReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 91,
      padding: const EdgeInsets.symmetric(horizontal: 26),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          if (compact) ...[
            Builder(
              builder: (context) => IconButton(
                onPressed: onMenu,
                icon: const Icon(Icons.menu_rounded),
                tooltip: 'Review history',
              ),
            ),
            const SizedBox(width: 5),
          ],
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Code review, without the guesswork.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.manrope(
                    fontSize: compact ? 15 : 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ANALYZE  /  UNDERSTAND  /  IMPROVE',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.ibmPlexMono(
                    fontSize: 9,
                    letterSpacing: 1.1,
                    color: _muted,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          if (!compact)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF17221C),
                border: Border.all(color: const Color(0xFF32452D)),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: _acid, size: 14),
                  const SizedBox(width: 7),
                  Text(
                    'GEMINI 2.5 FLASH',
                    style: GoogleFonts.ibmPlexMono(
                      color: _acid,
                      fontSize: 9,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),
          if (compact) ...[
            const SizedBox(width: 7),
            IconButton(
              tooltip: 'New review',
              onPressed: onNewReview,
              icon: const Icon(Icons.add_circle_outline_rounded, color: _acid),
            ),
          ],
        ],
      ),
    );
  }
}

class _InputPanel extends StatelessWidget {
  const _InputPanel({
    required this.titleController,
    required this.codeController,
    required this.language,
    required this.isAnalyzing,
    required this.onLanguageChanged,
    required this.onLoadSample,
    required this.onRunAudit,
  });

  final TextEditingController titleController;
  final TextEditingController codeController;
  final String language;
  final bool isAnalyzing;
  final ValueChanged<String?> onLanguageChanged;
  final VoidCallback onLoadSample;
  final VoidCallback onRunAudit;

  @override
  Widget build(BuildContext context) {
    return _PanelShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _PanelTitle(
            index: '01',
            title: 'Code input',
            subtitle: 'Give your code a title and choose its language.',
          ),
          const SizedBox(height: 23),
          TextField(
            controller: titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Review title',
              hintText: 'e.g. Payment flow edge cases',
            ),
          ),
          const SizedBox(height: 13),
          DropdownButtonFormField<String>(
            key: ValueKey(language),
            initialValue: language,
            decoration: const InputDecoration(labelText: 'Language'),
            dropdownColor: _panelRaised,
            icon: const Icon(Icons.expand_more_rounded, color: _muted),
            items: _languages
                .map(
                  (item) => DropdownMenuItem(value: item, child: Text(item)),
                )
                .toList(),
            onChanged: onLanguageChanged,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                'SOURCE',
                style: GoogleFonts.ibmPlexMono(
                  fontSize: 10,
                  letterSpacing: 1,
                  color: _muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: codeController,
                builder: (context, value, child) {
                  return Text(
                    '${value.text.split('\n').length} LINES',
                    style: GoogleFonts.ibmPlexMono(
                      fontSize: 9,
                      color: _muted,
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0A100F),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _line),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: 42,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0D1512),
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(11),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 15,
                    width: 42,
                    child: Text(
                      '···',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.ibmPlexMono(
                        color: _muted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(50, 9, 8, 9),
                    child: TextField(
                      controller: codeController,
                      maxLines: null,
                      expands: true,
                      textAlignVertical: TextAlignVertical.top,
                      keyboardType: TextInputType.multiline,
                      style: GoogleFonts.ibmPlexMono(
                        fontSize: 12,
                        height: 1.6,
                        color: const Color(0xFFD9E2D9),
                      ),
                      cursorColor: _acid,
                      decoration: const InputDecoration(
                        hintText: '// Paste code to inspect…',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onLoadSample,
                  icon: const Icon(Icons.bug_report_outlined, size: 17),
                  label: const Text('Load Sample Buggy Code'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFCFD8D0),
                    side: const BorderSide(color: _line),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              onPressed: isAnalyzing ? null : onRunAudit,
              icon: isAnalyzing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: _canvas,
                      ),
                    )
                  : const Icon(Icons.bolt_rounded, size: 19),
              label: Text(isAnalyzing ? 'Analyzing…' : 'Run AI Audit'),
              style: FilledButton.styleFrom(
                backgroundColor: _acid,
                foregroundColor: _canvas,
                disabledBackgroundColor: _acid.withValues(alpha: 0.5),
                textStyle: GoogleFonts.manrope(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutputPanel extends StatelessWidget {
  const _OutputPanel({required this.review, required this.onCopyCode});

  final CodeReview? review;
  final VoidCallback onCopyCode;

  @override
  Widget build(BuildContext context) {
    if (review == null) {
      return _PanelShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _PanelTitle(
              index: '02',
              title: 'Audit results',
              subtitle: 'Your findings will appear here.',
            ),
            Expanded(
              child: Center(
                child: Container(
                  width: 225,
                  height: 225,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF25322B)),
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF1B2A20).withValues(alpha: 0.9),
                        _panel.withValues(alpha: 0.2),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.radar_rounded,
                        color: _acid,
                        size: 47,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'READY TO SCAN',
                        style: GoogleFonts.ibmPlexMono(
                          color: _acid,
                          fontSize: 10,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'Run an audit to reveal\nwhat the code is hiding.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          color: _muted,
                          height: 1.5,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: const Color(0xFF0C1411),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _line),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lock_outline_rounded,
                    color: _muted,
                    size: 16,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Analysis powered by Gemini 2.5 Flash',
                      style: GoogleFonts.manrope(color: _muted, fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return _PanelShell(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Row(
              children: [
                Expanded(
                  child: _PanelTitle(
                    index: '02',
                    title: 'Audit results',
                    subtitle:
                        '${review!.language}  /  ${_shortDate(review!.createdAt)}',
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A281D),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF35472A)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: _acid, size: 13),
                      const SizedBox(width: 6),
                      Text(
                        'COMPLETE',
                        style: GoogleFonts.ibmPlexMono(
                          color: _acid,
                          fontSize: 9,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: _line),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
              children: [
                _ResultSection(
                  label: 'EXECUTIVE SUMMARY',
                  icon: Icons.notes_rounded,
                  child: Text(
                    review!.summary,
                    style: GoogleFonts.manrope(
                      color: const Color(0xFFDCE4DB),
                      height: 1.65,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                _ResultSection(
                  label: 'TIME & SPACE COMPLEXITY',
                  icon: Icons.query_stats_rounded,
                  accent: _acid,
                  child: Text(
                    review!.timeComplexity,
                    style: GoogleFonts.ibmPlexMono(
                      color: const Color(0xFFDCE4DB),
                      height: 1.65,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                _ResultSection(
                  label: 'BUGS & SECURITY RISKS',
                  icon: Icons.gpp_maybe_outlined,
                  accent: const Color(0xFFFFB56B),
                  child: Text(
                    review!.bugsAndRisks,
                    style: GoogleFonts.manrope(
                      color: const Color(0xFFDCE4DB),
                      height: 1.65,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                _RefactoredCode(
                  code: review!.refactoredCode,
                  onCopy: onCopyCode,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelShell extends StatelessWidget {
  const _PanelShell({
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: _panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x16000000),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PanelTitle extends StatelessWidget {
  const _PanelTitle({
    required this.index,
    required this.title,
    required this.subtitle,
  });

  final String index;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          index,
          style: GoogleFonts.ibmPlexMono(
            color: _acid,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: GoogleFonts.manrope(color: _muted, fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ResultSection extends StatelessWidget {
  const _ResultSection({
    required this.label,
    required this.icon,
    required this.child,
    this.accent = _acid,
  });

  final String label;
  final IconData icon;
  final Widget child;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1512),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: accent),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.ibmPlexMono(
                  fontSize: 9,
                  color: accent,
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          child,
        ],
      ),
    );
  }
}

class _RefactoredCode extends StatelessWidget {
  const _RefactoredCode({required this.code, required this.onCopy});

  final String code;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0D1512),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 13, 9, 12),
            child: Row(
              children: [
                const Icon(Icons.code_rounded, color: _acid, size: 15),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'REFACTORED CODE',
                    style: GoogleFonts.ibmPlexMono(
                      fontSize: 9,
                      color: _acid,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: onCopy,
                  icon: const Icon(Icons.copy_rounded, size: 13),
                  label: const Text('Copy'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFDCE4DB),
                    textStyle: GoogleFonts.manrope(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: _line),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: SelectableText(
                code,
                style: GoogleFonts.ibmPlexMono(
                  fontSize: 11,
                  height: 1.6,
                  color: const Color(0xFFDCE4DB),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF351D1B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF7E3B33)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: Color(0xFFFF9A8B),
            size: 17,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              message,
              style: GoogleFonts.manrope(
                fontSize: 11,
                color: const Color(0xFFFFC5BD),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _shortDate(DateTime date) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return '$month/$day/${local.year}';
}
