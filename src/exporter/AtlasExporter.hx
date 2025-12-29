package exporter;

import openfl.display.MovieClip;
import sys.FileSystem;
import sys.io.File;
import util.ClipRenderer;
import packer.MaxRectsPacker;
import exporter.AtlasEntry;

class AtlasExporter {

    public static var lastEntries:Array<AtlasEntry> = [];

    public static function export(
        clip:MovieClip,
        out:String,
        name:String
    ):Void {

        FileSystem.createDirectory(out);

        var frames:Array<{id:Int, bmp:openfl.display.BitmapData}> = [];

        for (i in 0...clip.totalFrames) {
            clip.gotoAndStop(i + 1);
            frames.push({ id:i, bmp:ClipRenderer.render(clip) });
        }

        var packer = new MaxRectsPacker(2048, 2048);
        var result = packer.pack(frames);

        lastEntries = result.entries;

        File.saveBytes(out + "/" + name + ".png", result.png);
        File.saveContent(out + "/" + name + ".xml", result.toSparrowXML(name));
    }
}
