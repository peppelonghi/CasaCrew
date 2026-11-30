import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_image_kind.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class StudioImagePickerTest extends BaseTest {
  @override
  void tests() {
    test('validateStudioImageFile accetta JPG, PNG e WebP entro il limite', () {
      for (final ext in const ['jpg', 'JPG', 'jpeg', 'png', 'webp']) {
        expect(
          validateStudioImageFile(
            extension: ext,
            sizeBytes: 12 * 1024 * 1024,
            kind: StudioImageKind.propertyPhoto,
          ),
          isNull,
        );
      }
    });

    test('validateStudioImageFile rifiuta formati non supportati', () {
      for (final ext in const ['gif', 'heic', 'svg', '', null]) {
        expect(
          validateStudioImageFile(
            extension: ext,
            sizeBytes: 1024,
            kind: StudioImageKind.propertyPhoto,
          ),
          StudioImageValidationError.unsupportedFormat,
        );
      }
    });

    test('validateStudioImageFile rifiuta file oltre 12 MB o 20 MB', () {
      expect(
        validateStudioImageFile(
          extension: 'jpg',
          sizeBytes: 12 * 1024 * 1024 + 1,
          kind: StudioImageKind.propertyPhoto,
        ),
        StudioImageValidationError.fileTooLarge,
      );
      expect(
        validateStudioImageFile(
          extension: 'png',
          sizeBytes: 20 * 1024 * 1024,
          kind: StudioImageKind.portrait,
        ),
        isNull,
      );
      expect(
        validateStudioImageFile(
          extension: 'png',
          sizeBytes: 20 * 1024 * 1024 + 1,
          kind: StudioImageKind.portrait,
        ),
        StudioImageValidationError.fileTooLarge,
      );
    });
  }
}

void main() => StudioImagePickerTest().run();
