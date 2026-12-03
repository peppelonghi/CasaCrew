import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:share_handler/share_handler.dart';

import '../routing/app_router.dart';

/// Riceve i link condivisi da Chrome/Safari (Android/iOS) e li instrada verso
/// `/home/studio?url=...` non appena l'utente è autenticato nella shell Home.
@lazySingleton
class ShareLinkService {
  ShareLinkService(this._appRouter, this._sessionRepository);

  final AppRouter _appRouter;
  final SessionRepository _sessionRepository;

  StreamSubscription<SharedMedia>? _subscription;
  String? _pendingUrl;
  bool _started = false;

  Future<void> start() async {
    if (_started || kIsWeb) {
      debugPrint(
        'Casacrew --> [ShareLinkService] start skipped '
        '(started=$_started, isWeb=$kIsWeb)',
      );
      return;
    }
    _started = true;
    debugPrint('Casacrew --> [ShareLinkService] starting listener');
    _appRouter.router.routerDelegate.addListener(_flushPendingIfReady);

    try {
      final handler = ShareHandlerPlatform.instance;
      final initial = await handler.getInitialSharedMedia();
      debugPrint(
        'Casacrew --> [ShareLinkService] initial media: ${initial?.content}',
      );
      _handleMedia(initial);
      await handler.resetInitialSharedMedia();

      _subscription = handler.sharedMediaStream.listen(
        (media) {
          debugPrint(
            'Casacrew --> [ShareLinkService] stream media: ${media.content}',
          );
          _handleMedia(media);
        },
        onError: (Object error) {
          debugPrint('Casacrew --> [ShareLinkService] stream error: $error');
        },
      );
    } on MissingPluginException {
      debugPrint(
        'Casacrew --> [ShareLinkService] plugin not available on this platform',
      );
    } on UnimplementedError {
      debugPrint(
        'Casacrew --> [ShareLinkService] unimplemented on this platform',
      );
    } catch (error) {
      debugPrint('Casacrew --> [ShareLinkService] start error: $error');
    }
  }

  void _handleMedia(SharedMedia? media) {
    final url = extractSharedHttpUrl(media?.content);
    if (url == null) {
      if (media?.content != null) {
        debugPrint(
          'Casacrew --> [ShareLinkService] ignored non-http content: ${media?.content}',
        );
      }
      return;
    }
    debugPrint('Casacrew --> [ShareLinkService] queued shared URL: $url');
    _pendingUrl = url;
    _flushPendingIfReady();
  }

  void _flushPendingIfReady() {
    final url = _pendingUrl;
    if (url == null) return;
    if (_sessionRepository.currentSession == null) {
      debugPrint(
        'Casacrew --> [ShareLinkService] waiting for session before navigating',
      );
      return;
    }
    final currentPath =
        _appRouter.router.routerDelegate.currentConfiguration.uri.path;
    if (!currentPath.startsWith(HomeRoutingModule.pathHome)) {
      debugPrint(
        'Casacrew --> [ShareLinkService] waiting for /home (currentPath=$currentPath)',
      );
      return;
    }

    _pendingUrl = null;
    final encoded = Uri.encodeQueryComponent(url);
    final target = '${HomeRoutingModule.pathStudio}?url=$encoded';
    debugPrint('Casacrew --> [ShareLinkService] navigating to $target');
    _appRouter.router.go(target);
  }

  @disposeMethod
  Future<void> dispose() async {
    _appRouter.router.routerDelegate.removeListener(_flushPendingIfReady);
    await _subscription?.cancel();
    _subscription = null;
  }
}
