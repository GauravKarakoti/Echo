import 'package:server/src/services/title_summarizer.dart';
import 'package:test/test.dart';

void main() {
  const summarizer = TitleSummarizer();

  test('uses the first sentence as the title', () {
    expect(
      summarizer.summarize('Buy oat milk. Then call the dentist.'),
      'Buy oat milk.',
    );
  });

  test('falls back when the transcript is empty', () {
    expect(summarizer.summarize('   '), 'Untitled note');
  });
}
