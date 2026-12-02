import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter_test/flutter_test.dart';

const _layout = DraftLayout(templateId: 'platinum');
const _signature = DraftSignature(name: 'Marco Rossi');

Draft _draft(DraftSubject subject) => Draft(
      id: 'd1',
      caption: 'Didascalia',
      format: DraftFormat.vertical,
      subject: subject,
      layout: _layout,
      signature: _signature,
      channels: const {DraftChannel.instagram},
    );

void main() {
  group('PropertySubject.validate', () {
    test('immobile completo non ha problemi', () {
      const subject = PropertySubject(title: 'Trilocale', city: 'Catania', sqm: '105', price: '195000');
      expect(subject.validate(), isEmpty);
    });

    test('titolo e città mancanti', () {
      expect(
        const PropertySubject().validate(),
        [DraftIssue.missingTitle, DraftIssue.missingCity],
      );
    });

    test('numeri non validi, vuoti accettati', () {
      const subject = PropertySubject(
        title: 'T',
        city: 'C',
        sqm: '0',
        rooms: '2.5',
        baths: '',
        price: 'abc',
      );
      expect(
        subject.validate(),
        [DraftIssue.invalidSqm, DraftIssue.invalidRooms, DraftIssue.invalidPrice],
      );
    });

    test('appena messo in vendita richiede la vendita', () {
      const subject = PropertySubject(title: 'T', city: 'C', contract: ListingContract.rent);
      expect(subject.validate(), [DraftIssue.newListingRequiresSale]);
    });

    test('venduto richiede i giorni e la vendita', () {
      const subject = PropertySubject(
        title: 'T',
        city: 'C',
        contract: ListingContract.rent,
        post: SoldPost(),
      );
      expect(subject.validate(), [DraftIssue.soldRequiresDays, DraftIssue.soldRequiresSale]);
    });

    test('open house richiede la data e orari in ordine', () {
      const subject = PropertySubject(
        title: 'T',
        city: 'C',
        post: OpenHousePost(start: '13:00', end: '10:00'),
      );
      expect(
        subject.validate(),
        [DraftIssue.openHouseMissingDate, DraftIssue.openHouseInvalidTimeRange],
      );
    });
  });

  group('TopicSubject.validate', () {
    test('argomento con titolo non ha problemi', () {
      expect(const TopicSubject(title: '5 consigli').validate(), isEmpty);
    });

    test('titolo mancante', () {
      expect(const TopicSubject().validate(), [DraftIssue.missingTitle]);
    });

    test('titolo e testo oltre i limiti', () {
      final subject = TopicSubject(
        title: 'T' * (DraftLimits.topicTitle + 1),
        body: 'B' * (DraftLimits.topicBody + 1),
      );
      expect(subject.validate(), [DraftIssue.titleTooLong, DraftIssue.bodyTooLong]);
    });
  });

  group('Draft', () {
    test('ogni soggetto ha la sua foto', () {
      expect(_draft(const PropertySubject(coverImageUrl: 'casa.jpg')).coverImageUrl, 'casa.jpg');
      expect(_draft(const TopicSubject(coverImageUrl: 'idea.jpg')).coverImageUrl, 'idea.jpg');
    });

    test('switchTo porta la foto nel nuovo soggetto', () {
      final draft = _draft(const PropertySubject(title: 'Villa', coverImageUrl: 'casa.jpg'));
      expect(
        draft.switchTo(DraftKind.topic).subject,
        const TopicSubject(title: 'Villa', coverImageUrl: 'casa.jpg'),
      );
    });

    test('issues e isValid seguono il soggetto', () {
      expect(_draft(const TopicSubject()).isValid, isFalse);
      expect(_draft(const TopicSubject(title: 'Ok')).issues, isEmpty);
    });

    test('kind segue il soggetto', () {
      expect(_draft(const PropertySubject()).kind, DraftKind.property);
      expect(_draft(const TopicSubject()).kind, DraftKind.topic);
    });

    test('switchTo argomento tiene titolo, layout, firma e canali', () {
      final draft = _draft(
        const PropertySubject(title: 'Villa', city: 'Catania', price: '500000'),
      );

      final switched = draft.switchTo(DraftKind.topic);

      expect(switched.subject, const TopicSubject(title: 'Villa'));
      expect(switched.layout, _layout);
      expect(switched.signature, _signature);
      expect(switched.caption, 'Didascalia');
      expect(switched.channels, {DraftChannel.instagram});
      expect(switched.id, 'd1');
    });

    test('switchTo immobile riparte da un immobile vuoto con lo stesso titolo', () {
      final draft = _draft(
        const TopicSubject(topic: DraftTopic.consigliVendita, title: 'Consigli', body: 'Testo'),
      );

      expect(draft.switchTo(DraftKind.property).subject, const PropertySubject(title: 'Consigli'));
    });

    test('switchTo sullo stesso tipo non cambia nulla', () {
      final draft = _draft(const PropertySubject(title: 'Villa', city: 'Catania'));
      expect(draft.switchTo(DraftKind.property), same(draft));
    });
  });
}
