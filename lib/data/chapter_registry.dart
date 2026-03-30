import '../models/chapter_spec.dart';
import '../models/difficulty.dart';
import 'beginner_chapter1.dart';

class ChapterRegistry {
  ChapterRegistry._();

  static ChapterSpec? chapter(Difficulty difficulty, int chapterNumber) {
    if (chapterNumber < 1) return null;
    if (difficulty == Difficulty.beginner && chapterNumber == 1) {
      return beginnerChapter1;
    }
    return null;
  }
}
