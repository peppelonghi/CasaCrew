import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations_it.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_enum_l10n.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_state.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class StudioSocialCaptionTest extends BaseTest {
  @override
  void tests() {
    final l10n = HomeLocalizationsIt();

    test('socialCaption include data/orari Open House e firma', () {
      final data = const StudioData().copyWith(
        title: 'Attico panoramico',
        city: 'Catania',
        price: '320000',
        sqm: '140',
        rooms: '4',
        baths: '2',
        postKind: PostKind.openHouse,
        openHouseDate: DateTime(2026, 12, 5),
        openHouseStart: '10:00',
        openHouseEnd: '13:00',
        brandName: 'Marco Rossi',
        brandContact: '+39 333 1234567',
      );

      final caption = data.socialCaption(l10n);

      expect(caption, contains('OPEN HOUSE'));
      expect(caption, contains('05/12/2026 · 10:00 – 13:00'));
      expect(caption, contains('€ 320.000'));
      expect(caption, contains('Marco Rossi · +39 333 1234567'));
    });

    test('socialCaption omette il prezzo per i post Venduto', () {
      final data = const StudioData().copyWith(
        title: 'Villa singola',
        city: 'Aci Castello',
        price: '420000',
        postKind: PostKind.sold,
        soldInDays: '12',
        brandName: 'Marco Rossi',
        brandContact: '',
      );

      final caption = data.socialCaption(l10n);

      expect(caption, contains('VENDUTO IN 12 GIORNI'));
      expect(caption, isNot(contains('420')));
      expect(caption, isNot(contains('€')));
      expect(caption, endsWith('Marco Rossi'));
    });
  }
}

void main() => StudioSocialCaptionTest().run();
