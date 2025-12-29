package util;

import sys.FileSystem;
import haxe.io.Path;

class PsychDetector {
    public static function findModsFolder():String {
        var cwd = Sys.getCwd();
        var test = Path.join([cwd, "mods"]);
        return FileSystem.exists(test) ? test : null;
    }
}
