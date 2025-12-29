package util;

import openfl.display.MovieClip;
import openfl.display.BitmapData;
import openfl.geom.Matrix;

class ClipRenderer {
    public static function render(clip:MovieClip):BitmapData {
        var b = clip.getBounds(clip);
        var bmp = new BitmapData(
            Std.int(b.width),
            Std.int(b.height),
            true, 0
        );

        var m = new Matrix();
        m.translate(-b.x, -b.y);
        bmp.draw(clip, m);
        return bmp;
    }
}
