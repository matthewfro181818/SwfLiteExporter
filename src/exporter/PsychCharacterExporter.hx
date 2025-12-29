package exporter;

import sys.io.File;
import haxe.Json;

class PsychCharacterExporter {
    public static function export(
        name:String,
        anims:Map<String, Array<Int>>,
        out:String
    ) {
        var list = [];

        for (k in anims.keys()) {
            list.push({
                name: k,
                prefix: name + anims.get(k)[0],
                fps: 24,
                loop: k == "idle"
            });
        }

        File.saveContent(
            out + "/" + name + ".json",
            Json.stringify({
                image: name,
                animations: list,
                position: [0,0],
                camera_position: [0,0],
                scale: 1
            }, "\t")
        );
    }
}
