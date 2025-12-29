package exporter;

import sys.io.File;
import haxe.Json;
import exporter.AtlasEntry;

class SpritemapExporter {
    public static function export(
        name:String,
        entries:Array<AtlasEntry>,
        out:String
    ):Void {

        var sprites:Array<Dynamic> = [];

        for (e in entries) {
            sprites.push({
                name: name + e.id,
                x: e.x,
                y: e.y,
                w: e.w,
                h: e.h
            });
        }

        File.saveContent(
            out + "/spritemap1.json",
            Json.stringify({
                ATLAS: name + ".png",
                SCALE: 1,
                SPRITES: sprites
            }, "\t")
        );
    }
}
