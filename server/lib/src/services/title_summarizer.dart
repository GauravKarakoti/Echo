/// Lightweight extractive title generator. No paid summarization API is used.
class TitleSummarizer {
  const TitleSummarizer();

  static const _maxLength = 72;

  /// Builds a short title from [transcript].
  String summarize(String transcript) {
    final cleaned = transcript.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (cleaned.isEmpty) {
      return 'Untitled note';
    }

    final sentenceMatch = RegExp(r'^(.+?[.!?])(?:\s|$)').firstMatch(cleaned);
    var title = (sentenceMatch?.group(1) ?? cleaned).trim();
    if (title.length <= _maxLength) {
      return title;
    }

    final clipped = title.substring(0, _maxLength);
    final lastSpace = clipped.lastIndexOf(' ');
    title = (lastSpace > 24 ? clipped.substring(0, lastSpace) : clipped).trim();
    return '$title…';
  }
}
