import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_image_resolution.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class StudioImageResolutionTest extends BaseTest {
  @override
  void tests() {
    test('isUpscaledFor rileva quando la foto è più piccola del formato', () {
      const hdSquare = ImageResolutionInfo(width: 1200, height: 1200);
      expect(hdSquare.isUpscaledFor(GraphicFormat.square), isFalse);
      expect(hdSquare.isUpscaledFor(GraphicFormat.vertical), isTrue);
      expect(hdSquare.isUpscaledFor(GraphicFormat.story), isTrue);

      const fullStory = ImageResolutionInfo(width: 1080, height: 1920);
      expect(fullStory.isUpscaledFor(GraphicFormat.vertical), isFalse);
      expect(fullStory.isUpscaledFor(GraphicFormat.square), isFalse);
      expect(fullStory.isUpscaledFor(GraphicFormat.story), isFalse);

      const small = ImageResolutionInfo(width: 800, height: 600);
      expect(small.isUpscaledFor(GraphicFormat.square), isTrue);
    });
  }
}

void main() => StudioImageResolutionTest().run();
