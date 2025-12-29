package exporter;

import openfl.display.MovieClip;
import openfl.display.BitmapData;
import openfl.geom.Matrix;
import openfl.geom.Rectangle;
import sys.io.File;
import sys.FileSystem;

class XmlAtlasExporter
{
    public static function export(
        clip:MovieClip,
        out:String,
        name:String
    )
    {
        FileSystem.createDirectory(out);

        var xml = '<TextureAtlas imagePath="' + name + '.png">\n';

        for (i in 0...clip.totalFrames)
        {
            clip.gotoAndStop(i + 1);
            var b = clip.getBounds(clip);

            xml +=
                '<SubTexture name="' + name + i +
                '" x="0" y="0" width="' +
                Std.int(b.width) + '" height="' +
                Std.int(b.height) + '"/>\n';
        }

        xml += '</TextureAtlas>';
        File.saveContent(out + "/" + name + ".xml", xml);
    }
}
