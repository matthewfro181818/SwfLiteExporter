package packer;

import openfl.display.BitmapData;
import openfl.geom.Rectangle;
import openfl.display.PNGEncoderOptions;
import sys.io.File;

class MaxRectsPacker {
    public var width:Int;
    public var height:Int;
    var cursorX:Int = 0;
    var cursorY:Int = 0;
    var rowH:Int = 0;

    public function new(w:Int, h:Int) {
        width = w;
        height = h;
    }

    public function pack(frames:Array<{id:Int, bmp:BitmapData}>) {
        var atlas = new BitmapData(width, height, true, 0);
        var entries = [];

        for (f in frames) {
            if (cursorX + f.bmp.width > width) {
                cursorX = 0;
                cursorY += rowH;
                rowH = 0;
            }

            atlas.copyPixels(
                f.bmp,
                f.bmp.rect,
                new openfl.geom.Point(cursorX, cursorY)
            );

            entries.push({
                id: f.id,
                x: cursorX,
                y: cursorY,
                w: f.bmp.width,
                h: f.bmp.height
            });

            cursorX += f.bmp.width;
            rowH = Std.int(Math.max(rowH, f.bmp.height));
        }

        return {
            png: atlas.encode(atlas.rect, new PNGEncoderOptions()),
            entries: entries,
            toSparrowXML: function(name:String) {
                var xml = '<TextureAtlas imagePath="' + name + '.png">\n';
                for (e in entries) {
                    xml +=
                        '<SubTexture name="' + name + e.id +
                        '" x="' + e.x +
                        '" y="' + e.y +
                        '" width="' + e.w +
                        '" height="' + e.h + '"/>\n';
                }
                return xml + '</TextureAtlas>';
            }
        };
    }
}
