package cli;

import sys.FileSystem;
import sys.io.File;
import haxe.io.Path;
import haxe.Json;

import loader.SwfLiteLoader;
import exporter.*;
import util.*;
import util.AnimateUtil;
import openfl.utils.Assets;
import openfl.utils.AssetType;

class CliRunner {

    static var cfg = {
        zipOutput: false,
        autoDetectPsychMods: false,
        writeLog: true
    };

    public static function run(args:Array<String>):Void {

        if (FileSystem.exists("export.json")) {
            var c = Json.parse(File.getContent("export.json"));
            for (f in Reflect.fields(c))
                Reflect.setField(cfg, f, Reflect.field(c, f));
        }

        Logger.init(cfg.writeLog);

        if (args.length < 2) {
            Logger.log("Usage: swflite-exporter <input> <output>");
            return;
        }

        var input = args[0];
        var output = args[1];

        if (cfg.autoDetectPsychMods) {
            var mods = PsychDetector.findModsFolder();
            if (mods != null) {
                output = mods + "/_exported";
                Logger.log("Psych mods detected → " + output);
            }
        }

        if (!FileSystem.exists(output))
            FileSystem.createDirectory(output);

        var zips = [];

        if (FileSystem.isDirectory(input)) {
for (f in FileSystem.readDirectory(input)) {

    var full = Path.join([input, f]);

    // ✅ Skip directories
    if (FileSystem.isDirectory(full))
        continue;

    var lower = f.toLowerCase();
    if (lower.length < 4 || lower.substr(lower.length - 4) != ".zip")
        continue;

    zips.push(full);
}

        } else {
            zips.push(input);
        }

        var total = zips.length;
        var index = 0;

        for (zip in zips) {
            index++;
            Logger.log('[$index / $total] Exporting ' + zip);
            exportZip(zip, output);
        }

        Logger.log("DONE");
    }


static function exportZip(zipPath:String, outRoot:String):Void {

    var zipName = Path.withoutExtension(Path.withoutDirectory(zipPath));
    var outDir = Path.join([outRoot, zipName]);
    FileSystem.createDirectory(outDir);

SwfLiteLoader.load(zipPath, function(lib) {

    var classNames = lib.listClassNames();
    Logger.log("Found " + classNames.length + " classes in " + zipName);

    for (className in classNames) {
        var clip = lib.getMovieClip(className);
        if (clip == null) continue;

        var base = Path.join([outDir, className]);
        FileSystem.createDirectory(base);

        FrameExporter.export(clip, base + "/frames");
        var anims = SymbolUtil.detectAnimations(clip);

        AtlasExporter.export(clip, base + "/atlas", className);
        SpritemapExporter.export(className, AtlasExporter.lastEntries, base);
        PsychCharacterExporter.export(className, anims, base);
    }

    Assets.cache.clear();

}, function(err:String) {
    Logger.log("ERROR loading " + zipPath);
    Logger.log(err);
});
}
}