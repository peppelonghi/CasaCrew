import 'package:casacrew_home/l10n/home_localizations.dart';

import '../../studio_shared/graphic_l10n.dart';
import 'post_state.dart';

extension PostDataL10n on PostData {
  /// Testo del post: argomento, titolo, testo e firma.
  String socialCaption(HomeLocalizations l10n) {
    final signatureLine = (signature.text ?? '')
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .join(' · ');
    return [
      topic.label(l10n),
      if (title.trim().isNotEmpty) title.trim(),
      if (body.trim().isNotEmpty) body.trim(),
      if (signatureLine.isNotEmpty) signatureLine,
    ].join('\n');
  }
}
