import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations_it.dart';
import 'package:casacrew_home/src/presentation/tab_post/uimodel/post_l10n.dart';
import 'package:casacrew_home/src/presentation/tab_post/uimodel/post_state.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class PostL10nTest extends BaseTest {
  @override
  void tests() {
    final l10n = HomeLocalizationsIt();

    test('il testo del post ha argomento, titolo, testo e firma', () {
      const data = PostData(
        draft: Draft(
          id: '',
          caption: '',
          format: DraftFormat.vertical,
          subject: TopicSubject(
            topic: DraftTopic.consigliVendita,
            title: 'Luce e ordine',
            body: 'Prima delle visite apri le finestre.',
          ),
          signature: DraftSignature(text: 'Carla Caprio\n\n333 123 4567'),
        ),
      );

      expect(
        data.socialCaption(l10n),
        'Consigli per vendere\n'
        'Luce e ordine\n'
        'Prima delle visite apri le finestre.\n'
        'Carla Caprio · 333 123 4567',
      );
    });

    test('senza testo e firma restano argomento e titolo', () {
      const data = PostData(
        draft: Draft(
          id: '',
          caption: '',
          format: DraftFormat.vertical,
          subject: TopicSubject(title: 'Idee'),
        ),
      );

      expect(data.socialCaption(l10n), 'Curiosità\nIdee');
    });
  }
}

void main() => PostL10nTest().run();
