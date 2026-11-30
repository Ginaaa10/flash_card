import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:flash_card_app/shared/models/compare_term_model.dart';
import 'package:flash_card_app/shared/models/flashcard_face_model.dart';
import 'package:flash_card_app/shared/models/flashcard_model.dart';
import 'package:flash_card_app/shared/models/stroke_model.dart';
import 'package:flash_card_app/shared/services/firestore_service.dart';

class FlashcardNotifier extends StateNotifier<List<FlashcardModel>> {
  bool _isLoading = false;
  
  FlashcardNotifier() : super([]) {
    loadFlashcards();
  }

  bool get isLoading => _isLoading;

  Future<void> loadFlashcards() async {
    if (state.isNotEmpty) return;
    _isLoading = true;
    try {
      state = await FirestoreService.getAllFlashcards();
    } catch (e) {
      debugPrint('loadFlashcards failed: $e');
    } finally {
      _isLoading = false;
    }
  }

  Future<void> refreshFlashcards() async {
    _isLoading = true;
    try {
      state = await FirestoreService.getAllFlashcards();
    } finally {
      _isLoading = false;
    }
  }

  /// Drops the in-memory list and fetches the flashcards of the current user.
  /// Used after sign in / sign out, when the user id changes.
  Future<void> reload() async {
    state = [];
    try {
      await refreshFlashcards();
    } catch (e) {
      debugPrint('reload failed: $e');
    }
  }

  FlashcardModel? getFlashcard(String id) {
    try {
      return state.firstWhere((fc) => fc.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<FlashcardModel> createFlashcard({
    String? id,
    required String title,
    List<StrokeModel>? frontStrokes,
    List<StrokeModel>? backStrokes,
    String frontName = 'Front',
    String backName = 'Back',
    String? frontText,
    String? backText,
    String? frontBackgroundImage,
    String? backBackgroundImage,
    List<FlashcardFace>? extraFaces,
    String borderStyle = 'solid',
    int borderColor = 0xFF6366F1,
    double borderWidth = 2.0,
    double borderRadius = 16.0,
    String layout = 'standard',
    List<CompareTerm> compareTerms = const [],
    List<String> compareRows = const [],
    String? compareRule,
    String? compareMistake,
  }) async {
    final now = DateTime.now();
    final flashcard = FlashcardModel(
      id: id ?? const Uuid().v4(),
      title: title,
      frontStrokes: frontStrokes ?? [],
      backStrokes: backStrokes ?? [],
      frontName: frontName,
      backName: backName,
      frontText: frontText,
      backText: backText,
      createdAt: now,
      updatedAt: now,
      tags: [],
      reviewCount: 0,
      frontBackgroundImage: frontBackgroundImage,
      backBackgroundImage: backBackgroundImage,
      extraFaces: extraFaces ?? [],
      borderStyle: borderStyle,
      borderColor: borderColor,
      borderWidth: borderWidth,
      borderRadius: borderRadius,
      layout: layout,
      compareTerms: compareTerms,
      compareRows: compareRows,
      compareRule: compareRule,
      compareMistake: compareMistake,
    );
    await FirestoreService.saveFlashcard(flashcard);
    state = [flashcard, ...state];
    return flashcard;
  }

  Future<void> updateFlashcard(FlashcardModel flashcard) async {
    final updated = flashcard.copyWith(updatedAt: DateTime.now());
    await FirestoreService.saveFlashcard(updated);
    state = [
      for (final fc in state)
        if (fc.id == updated.id) updated else fc,
    ];
  }

  Future<void> updateFrontStrokes(String id, List<StrokeModel> strokes) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(frontStrokes: strokes));
    }
  }

  Future<void> updateBackStrokes(String id, List<StrokeModel> strokes) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(backStrokes: strokes));
    }
  }

  Future<void> updateRecognizedText(String id, {
    String? frontText,
    String? backText,
  }) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(
        frontRecognizedText: frontText ?? flashcard.frontRecognizedText,
        backRecognizedText: backText ?? flashcard.backRecognizedText,
      ));
    }
  }

  Future<void> deleteFlashcard(String id) async {
    await FirestoreService.deleteFlashcard(id);
    state = state.where((fc) => fc.id != id).toList();
  }

  Future<void> deleteAllFlashcards() async {
    await FirestoreService.deleteAllFlashcards();
    state = [];
  }

  void searchFlashcards(String query) {
    if (query.isEmpty) {
      loadFlashcards();
      return;
    }
    final lowerQuery = query.toLowerCase();
    state = state.where((fc) => matchesQuery(fc, lowerQuery)).toList();
  }

  Future<void> incrementReviewCount(String id) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(
        reviewCount: flashcard.reviewCount + 1,
        lastReviewedAt: DateTime.now(),
      ));
    }
  }

  Future<void> toggleFavorite(String id) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(
        isFavorite: !flashcard.isFavorite,
      ));
    }
  }

  Future<void> setGroupName(String id, String? groupName) async {
    final flashcard = getFlashcard(id);
    if (flashcard != null) {
      await updateFlashcard(flashcard.copyWith(
        groupName: groupName,
      ));
    }
  }

  List<String> getAllGroups() {
    final groups = <String>{};
    for (final fc in state) {
      if (fc.groupName != null && fc.groupName!.isNotEmpty) {
        groups.add(fc.groupName!);
      }
    }
    return groups.toList()..sort();
  }

  List<FlashcardModel> getFlashcardsByGroup(String groupName) {
    return state.where((fc) => fc.groupName == groupName).toList();
  }
}

final flashcardProvider =
    StateNotifierProvider<FlashcardNotifier, List<FlashcardModel>>((ref) {
  return FlashcardNotifier();
});

final flashcardByIdProvider =
    Provider.family<FlashcardModel?, String>((ref, id) {
  final flashcards = ref.watch(flashcardProvider);
  try {
    return flashcards.firstWhere((fc) => fc.id == id);
  } catch (_) {
    return null;
  }
});

final flashcardSearchProvider = StateProvider<String>((ref) => '');

final flashcardGroupFilterProvider = StateProvider<String?>((ref) => null);

/// Whether [flashcard] contains [lowerQuery] in any text the user can search,
/// including the text of extra sides.
bool matchesQuery(FlashcardModel flashcard, String lowerQuery) {
  bool hasText(String? value) =>
      value != null && value.toLowerCase().contains(lowerQuery);

  if (flashcard.title.toLowerCase().contains(lowerQuery)) return true;
  // Only match custom side names: the defaults "Front"/"Back" would otherwise
  // make every card match those queries.
  if (flashcard.frontName != 'Front' && hasText(flashcard.frontName)) {
    return true;
  }
  if (flashcard.backName != 'Back' && hasText(flashcard.backName)) {
    return true;
  }
  if (hasText(flashcard.frontText) ||
      hasText(flashcard.backText) ||
      hasText(flashcard.frontRecognizedText) ||
      hasText(flashcard.backRecognizedText)) {
    return true;
  }
  for (final face in flashcard.extraFaces) {
    if (hasText(face.name) ||
        hasText(face.text) ||
        hasText(face.recognizedText)) {
      return true;
    }
  }
  // Comparison cards keep their content outside the sides.
  if (hasText(flashcard.compareRule) || hasText(flashcard.compareMistake)) {
    return true;
  }
  if (flashcard.compareRows.any((row) => hasText(row))) return true;
  for (final term in flashcard.compareTerms) {
    if (hasText(term.word) || hasText(term.reading)) return true;
    if (term.cells.any((cell) => hasText(cell))) return true;
  }
  return flashcard.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
}

final filteredFlashcardProvider = Provider<List<FlashcardModel>>((ref) {
  final flashcards = ref.watch(flashcardProvider);
  final searchQuery = ref.watch(flashcardSearchProvider);
  final groupFilter = ref.watch(flashcardGroupFilterProvider);

  var result = flashcards;

  if (groupFilter != null && groupFilter.isNotEmpty) {
    result = result.where((fc) => fc.groupName == groupFilter).toList();
  }

  if (searchQuery.isEmpty) return result;

  final lowerQuery = searchQuery.toLowerCase();
  return result.where((fc) => matchesQuery(fc, lowerQuery)).toList();
});

final favoriteFlashcardProvider = Provider<List<FlashcardModel>>((ref) {
  final flashcards = ref.watch(flashcardProvider);
  return flashcards.where((fc) => fc.isFavorite).toList();
});

final allGroupsProvider = Provider<List<String>>((ref) {
  final flashcards = ref.watch(flashcardProvider);
  final groups = <String>{};
  for (final fc in flashcards) {
    if (fc.groupName != null && fc.groupName!.isNotEmpty) {
      groups.add(fc.groupName!);
    }
  }
  return groups.toList()..sort();
});
