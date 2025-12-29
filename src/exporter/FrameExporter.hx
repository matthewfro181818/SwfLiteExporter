package exporter;

import openfl.display.MovieClip;
import openfl.display.PNGEncoderOptions;
import openfl.utils.ByteArray;
import sys.FileSystem;
import sys.io.File;
import util.ClipRenderer;

class FrameExporter {
    public static function export(clip:MovieClip, out:String) {
        FileSystem.createDirectory(out);

        for (i in 0...clip.totalFrames) {
            clip.gotoAndStop(i + 1);

            var bmp = ClipRenderer.render(clip);
            var bytes = new ByteArray();
            bmp.encode(bmp.rect, new PNGEncoderOptions(), bytes);

            File.saveBytes(
                out + "/frame_" + StringTools.lpad('$i', "0", 4) + ".png",
                bytes
            );
        }
    }
}
