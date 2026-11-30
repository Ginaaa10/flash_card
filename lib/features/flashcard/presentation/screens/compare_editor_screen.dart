import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'package:flash_card_app/core/theme/app_theme.dart';
import 'package:flash_card_app/features/flashcard/domain/providers/flashcard_provider.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';
import 'package:flash_card_app/shared/services/cjk_font_service.dart';

/// Row headers a new comparison card starts with.
const List<String> kDefaultCompareRows = ['Loại từ', 'Đi với', 'Ví dụ'];

const double _labelWidth = 110;
const double _cellWidth = 172;
const double _gap = 8;

/// Editor for a comparison card: several words side by side, one column each,
/// with a shared set of attribute rows and a one-line rule.
class CompareEditorScreen extends ConsumerStatefulWidget {
  const CompareEditorScreen({super.key, required this.flashcardId});

  final String flashcardId;

  @override
  ConsumerState<CompareEditorScreen> createState() =>
      _CompareEditorScreenState();
}

class _CompareEditorScreenState extends ConsumerState<CompareEditorScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _ruleController = TextEditingController();
  final TextEditingController _mistakeController = TextEditingController();

  List<String> _rows = <String>[];
  List<_TermState> _terms = <_TermState>[];
  String? _groupName;
  bool _isFavorite = false;
  bool _hasLoaded = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    // Terms are almost always Chinese/Japanese, and the user may type them at
    // any moment: load the bundled CJK font before the first keystroke.
    CjkFontService.warmUp();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ruleController.dispose();
    _mistakeController.dispose();
    for (final term in _terms) {
      term.dispose();
    }
    super.dispose();
  }

  void _loadFromCard(FlashcardModel card) {
    _hasLoaded = true;
    _titleController.text = card.title;
    _ruleController.text = card.compareRule ?? '';
    _mistakeController.text = card.compareMistake ?? '';
    _groupName = card.groupName;
    _isFavorite = card.isFavorite;
    _rows = card.compareRows.isEmpty
        ? <String>[...kDefaultCompareRows]
        : <String>[...card.compareRows];
    _terms = [
      for (final term in card.alignedCompareTerms)
        _TermState(
          id: term.id,
          colorIndex: term.colorIndex,
          word: term.word,
          reading: term.reading,
          cells: term.cellsFor(_rows.length),
        ),
    ];
    if (_terms.isEmpty) {
      _terms = [_emptyTerm(0), _emptyTerm(1)];
    }
  }

  _TermState _emptyTerm(int colorIndex) => _TermState(
        id: const Uuid().v4(),
        colorIndex: colorIndex,
        cells: List<String>.filled(_rows.length, ''),
      );

  int _nextColor() => _terms.length;

  // ---------------------------------------------------------------- terms

  void _addTerm() {
    setState(() {
      _terms = [
        ..._terms,
        _TermState(
          id: const Uuid().v4(),
          colorIndex: _nextColor(),
          cells: List<String>.filled(_rows.length, ''),
        ),
      ];
    });
  }

  void _deleteTerm(int index) {
    final removed = _terms[index];
    setState(() {
      _terms = [..._terms]..removeAt(index);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => removed.dispose());
  }

  void _moveTerm(int index, int delta) {
    final target = index + delta;
    if (target < 0 || target >= _terms.length) return;
    setState(() {
      final next = [..._terms];
      final term = next.removeAt(index);
      next.insert(target, term);
      _terms = next;
    });
  }

  // ----------------------------------------------------------------- rows

  Future<void> _addRow() async {
    final name = await _askRowName(title: 'Thêm hàng');
    if (name == null) return;
    setState(() {
      _rows = [..._rows, name];
      for (final term in _terms) {
        term.cellControllers.add(TextEditingController());
      }
    });
  }

  Future<void> _renameRow(int index) async {
    final name =
        await _askRowName(title: 'Đổi tên hàng', initial: _rows[index]);
    if (name == null) return;
    setState(() {
      _rows = [..._rows]..[index] = name;
    });
  }

  Future<void> _deleteRow(int index) async {
    final hasContent = _terms
        .any((term) => term.cellControllers[index].text.trim().isNotEmpty);
    if (hasContent) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Xoá hàng?'),
          content: Text(
            'Xoá hàng "${_rows[index]}" cùng nội dung của mọi từ trong hàng này?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Huỷ'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Xoá'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    final removed = <TextEditingController>[
      for (final term in _terms) term.cellControllers[index],
    ];
    setState(() {
      _rows = [..._rows]..removeAt(index);
      for (final term in _terms) {
        term.cellControllers.removeAt(index);
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final controller in removed) {
        controller.dispose();
      }
    });
  }

  Future<String?> _askRowName({required String title, String? initial}) async {
    final controller = TextEditingController(text: initial ?? '');
    String? error;

    final result = await showDialog<String>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(title),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLength: 30,
            style: const TextStyle(
              fontFamilyFallback: [CjkFontService.family],
            ),
            decoration: InputDecoration(
              labelText: 'Tên hàng',
              hintText: 'Ví dụ: Nghĩa, Cách dùng, Lỗi hay nhầm',
              border: const OutlineInputBorder(),
              errorText: error,
            ),
            onSubmitted: (value) {
              final name = value.trim();
              if (name.isEmpty) {
                setDialogState(() => error = 'Nhập tên hàng');
                return;
              }
              Navigator.of(context).pop(name);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Huỷ'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isEmpty) {
                  setDialogState(() => error = 'Nhập tên hàng');
                  return;
                }
                Navigator.of(context).pop(name);
              },
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    return result;
  }

  // ----------------------------------------------------------------- save

  Future<bool> _save() async {
    if (_isSaving) return false;

    final rows = [for (final row in _rows) row.trim()];
    final terms = <CompareTerm>[];
    for (final term in _terms) {
      final word = term.wordController.text.trim();
      final cells = [for (final cell in term.cellControllers) cell.text.trim()];
      final hasContent = cells.any((cell) => cell.isNotEmpty);
      if (word.isEmpty && !hasContent) continue;
      terms.add(
        CompareTerm(
          id: term.id,
          word: word,
          reading: term.readingController.text.trim(),
          cells: cells,
          colorIndex: term.colorIndex,
        ),
      );
    }

    if (terms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thêm ít nhất một từ để so sánh')),
      );
      return false;
    }

    final title = _titleController.text.trim();
    final rule = _ruleController.text.trim();
    final mistake = _mistakeController.text.trim();
    final fallbackTitle = terms
        .map((term) => term.word)
        .where((word) => word.isNotEmpty)
        .join(' / ');

    final notifier = ref.read(flashcardProvider.notifier);
    final existing = ref.read(flashcardByIdProvider(widget.flashcardId));
    if (existing == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không tìm thấy thẻ')),
        );
      }
      return false;
    }

    setState(() => _isSaving = true);
    try {
      await notifier.updateFlashcard(
        existing.copyWith(
          title: title.isEmpty
              ? (fallbackTitle.isEmpty ? 'Thẻ so sánh' : fallbackTitle)
              : title,
          layout: 'compare',
          compareRows: rows,
          compareTerms: [
            for (final term in terms) term.normalized(rows.length),
          ],
          compareRule: rule.isEmpty ? null : rule,
          compareMistake: mistake.isEmpty ? null : mistake,
          groupName: _groupName,
          isFavorite: _isFavorite,
        ),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Đã lưu'), duration: Duration(seconds: 1)),
        );
      }
      return true;
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lưu thất bại: $error')),
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _showGroupDialog() async {
    final controller = TextEditingController(text: _groupName ?? '');
    final groups = ref.read(flashcardProvider.notifier).getAllGroups();

    final result = await showDialog<String?>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nhóm'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              autofocus: true,
              style: const TextStyle(
                fontFamilyFallback: [CjkFontService.family],
              ),
              decoration: const InputDecoration(
                hintText: 'Tên nhóm (để trống = không nhóm)',
                border: OutlineInputBorder(),
              ),
            ),
            if (groups.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Nhóm đã có:',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final group in groups)
                    ActionChip(
                      label: Text(group),
                      onPressed: () => controller.text = group,
                    ),
                ],
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop('__clear__'),
            child: const Text('Bỏ nhóm'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Huỷ'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (result == null) return;
    setState(() {
      _groupName = result == '__clear__' || result.isEmpty ? null : result;
    });
  }

  // ------------------------------------------------------------------ ui

  @override
  Widget build(BuildContext context) {
    final card = ref.watch(flashcardByIdProvider(widget.flashcardId));
    if (card != null && !_hasLoaded) {
      _loadFromCard(card);
    }

    final theme = Theme.of(context);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF8F9FE), Color(0xFFF0F2FF), Color(0xFFE8EDFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.white.withOpacity(0.85),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
            onPressed: () async {
              final saved = await _save();
              if (saved && mounted) context.go('/');
            },
          ),
          title: TextField(
            controller: _titleController,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
              fontFamilyFallback: [CjkFontService.family],
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              filled: false,
              hintText: 'Thẻ so sánh',
              hintStyle: TextStyle(color: Color(0xFF94A3B8)),
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: _isFavorite ? 'Bỏ yêu thích' : 'Yêu thích',
              onPressed: () => setState(() => _isFavorite = !_isFavorite),
              icon: Icon(
                _isFavorite ? Icons.star : Icons.star_border,
                color: _isFavorite ? AppTheme.yellowLight : Colors.grey,
              ),
            ),
            IconButton(
              tooltip: 'Lưu',
              onPressed: _isSaving
                  ? null
                  : () async {
                      final saved = await _save();
                      if (saved && mounted) context.go('/');
                    },
              icon: const Icon(Icons.check_circle, color: AppTheme.greenDark),
            ),
          ],
        ),
        body: card == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTopBar(theme),
                    const SizedBox(height: 16),
                    _buildTable(),
                    const SizedBox(height: 20),
                    _buildRowsSection(),
                    const SizedBox(height: 20),
                    _buildRuleSection(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildTopBar(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _pillButton(
                icon: Icons.add,
                label: 'Thêm từ',
                colors: const [Color(0xFF43E97B), Color(0xFF38F9D7)],
                onTap: _addTerm,
              ),
              _pillButton(
                icon: Icons.add_box_outlined,
                label: 'Thêm hàng',
                colors: const [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                onTap: _addRow,
              ),
              _pillButton(
                icon: Icons.folder_outlined,
                label: _groupName == null ? 'Nhóm' : 'Nhóm: $_groupName',
                colors: const [Color(0xFF667EEA), Color(0xFF764BA2)],
                onTap: _showGroupDialog,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _pillButton({
    required IconData icon,
    required String label,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: colors.last.withOpacity(0.35),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: Colors.white),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 160),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTable() {
    if (_terms.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            const Icon(Icons.compare_arrows,
                size: 40, color: AppTheme.purpleLight),
            const SizedBox(height: 8),
            const Text(
              'Chưa có từ nào để so sánh',
              style: TextStyle(color: Color(0xFF1E293B)),
            ),
            const SizedBox(height: 4),
            Text(
              'Bấm "Thêm từ" để bắt đầu',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.top,
              columnWidths: {
                0: const FixedColumnWidth(_labelWidth + _gap),
                for (var i = 0; i < _terms.length; i++)
                  i + 1: const FixedColumnWidth(_cellWidth + _gap),
              },
              children: [
                TableRow(
                  children: [
                    const SizedBox.shrink(),
                    for (var i = 0; i < _terms.length; i++) _buildTermHeader(i),
                  ],
                ),
                for (var row = 0; row < _rows.length; row++)
                  TableRow(
                    children: [
                      _buildRowLabel(_rows[row]),
                      for (final term in _terms) _buildCell(term, row),
                    ],
                  ),
              ],
            ),
          ),
          if (_terms.length > 2) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.swipe, size: 14, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Text(
                  'Kéo ngang để xem các từ còn lại',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTermHeader(int index) {
    final term = _terms[index];
    return Padding(
      padding: const EdgeInsets.only(right: _gap, bottom: 6),
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 6, 4, 4),
        decoration: BoxDecoration(
          color: AppTheme.getCardColor(term.colorIndex),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            TextField(
              controller: term.wordController,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E293B),
                fontFamilyFallback: [CjkFontService.family],
              ),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Từ',
                hintStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: term.readingController,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF64748B),
                      fontFamilyFallback: [CjkFontService.family],
                    ),
                    decoration: const InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: 'Phiên âm',
                      hintStyle:
                          TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                    ),
                  ),
                ),
                SizedBox(
                  width: 26,
                  height: 26,
                  child: PopupMenuButton<String>(
                    padding: EdgeInsets.zero,
                    iconSize: 16,
                    icon: const Icon(Icons.more_vert, color: Color(0xFF64748B)),
                    tooltip: 'Tuỳ chọn',
                    onSelected: (value) {
                      switch (value) {
                        case 'left':
                          _moveTerm(index, -1);
                          break;
                        case 'right':
                          _moveTerm(index, 1);
                          break;
                        case 'delete':
                          _deleteTerm(index);
                          break;
                      }
                    },
                    itemBuilder: (context) => [
                      if (index > 0)
                        const PopupMenuItem(
                          value: 'left',
                          child: Text('Chuyển sang trái'),
                        ),
                      if (index < _terms.length - 1)
                        const PopupMenuItem(
                          value: 'right',
                          child: Text('Chuyển sang phải'),
                        ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Xoá từ này'),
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

  Widget _buildRowLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: _gap, top: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF475569),
            fontFamilyFallback: [CjkFontService.family],
          ),
        ),
      ),
    );
  }

  Widget _buildCell(_TermState term, int row) {
    return Padding(
      padding: const EdgeInsets.only(right: _gap, bottom: 6),
      child: TextField(
        controller: term.cellControllers[row],
        minLines: 1,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        style: const TextStyle(
          fontSize: 13,
          height: 1.35,
          color: Color(0xFF1E293B),
          fontFamilyFallback: [CjkFontService.family],
        ),
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: Colors.white,
          hintText: '...',
          hintStyle: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 13),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppTheme.purpleLight),
          ),
        ),
      ),
    );
  }

  Widget _buildRowsSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.view_column_outlined,
                  size: 18, color: Color(0xFF475569)),
              const SizedBox(width: 6),
              const Text(
                'Các hàng so sánh',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _addRow,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Thêm hàng'),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.purpleLight,
                ),
              ),
            ],
          ),
          for (var i = 0; i < _rows.length; i++)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _rows[i],
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF1E293B),
                        fontFamilyFallback: [CjkFontService.family],
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Đổi tên',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.edit_outlined,
                        size: 16, color: Color(0xFF64748B)),
                    onPressed: () => _renameRow(i),
                  ),
                  IconButton(
                    tooltip: 'Xoá hàng',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.delete_outline,
                        size: 16, color: AppTheme.coralLight),
                    onPressed: () => _deleteRow(i),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRuleSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, size: 18, color: AppTheme.orangeLight),
              const SizedBox(width: 6),
              const Text(
                'Quy tắc nhanh',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _ruleController,
            minLines: 1,
            maxLines: 3,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1E293B),
              fontFamilyFallback: [CjkFontService.family],
            ),
            decoration: InputDecoration(
              hintText: 'Ví dụ: Danh từ trước 的, động từ trước 地, mức độ sau 得',
              hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.warning_amber_rounded,
                  size: 18, color: AppTheme.coralLight),
              const SizedBox(width: 6),
              const Text(
                'Lỗi hay nhầm',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _mistakeController,
            minLines: 1,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1E293B),
              fontFamilyFallback: [CjkFontService.family],
            ),
            decoration: InputDecoration(
              hintText: 'Ví dụ: 跑的快 ❌ (đúng: 跑得快)',
              hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
              filled: true,
              fillColor: const Color(0xFFFFF5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade200),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Mutable editor state for one compared word.
class _TermState {
  _TermState({
    required this.id,
    required this.colorIndex,
    String word = '',
    String reading = '',
    List<String> cells = const [],
  })  : wordController = TextEditingController(text: word),
        readingController = TextEditingController(text: reading),
        cellControllers = [
          for (final cell in cells) TextEditingController(text: cell),
        ];

  final String id;
  final int colorIndex;
  final TextEditingController wordController;
  final TextEditingController readingController;
  final List<TextEditingController> cellControllers;

  void dispose() {
    wordController.dispose();
    readingController.dispose();
    for (final controller in cellControllers) {
      controller.dispose();
    }
  }
}
