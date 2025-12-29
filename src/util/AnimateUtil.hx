package util;

import haxe.Json;
import openfl.display.MovieClip;
import swf.exporters.animate.AnimateLibrary;

class AnimateUtil {

    /**
     * Extract exported class names directly from library.json
     * This works on ALL swflite / animate versions.
     */
    public static function getClassNamesFromJson(jsonText:String):Array<String> {
        var result:Array<String> = [];

        var data:Dynamic = Json.parse(jsonText);

        // library.json format:
        // {
        //   "library": {
        //     "MyClass": { "type": "movieclip", ... }
        //   }
        // }

        if (Reflect.hasField(data, "library")) {
            var lib:Dynamic = Reflect.field(data, "library");
            for (key in Reflect.fields(lib)) {
                var entry:Dynamic = Reflect.field(lib, key);
                if (entry != null && Reflect.field(entry, "type") == "movieclip") {
                    result.push(key);
                }
            }
        }

        return result;
    }

    /** Instantiate MovieClip from AnimateLibrary */
    public static function create(lib:AnimateLibrary, className:String):MovieClip {
        return lib.getMovieClip(className);
    }
}
