package util;

import sys.io.File;
import sys.FileSystem;
import haxe.zip.Writer;
import haxe.zip.Entry;
import haxe.ds.List;
import haxe.io.Path;
import Date;

class ZipUtil {

    public static function zipFolder(folder:String, out:String):Void {

        var entries = new List<Entry>();

        function walk(dir:String, base:String):Void {
            for (f in FileSystem.readDirectory(dir)) {

                var full = Path.join([dir, f]);
                var rel  = base == "" ? f : Path.join([base, f]);

                if (FileSystem.isDirectory(full)) {
                    walk(full, rel);
                } else {
                    var bytes = File.getBytes(full);

                    entries.add({
                        fileName: rel,
                        fileSize: bytes.length,
                        dataSize: bytes.length,
                        fileTime: Date.now(),
                        data: bytes,
                        compressed: false,
                        crc32: null,
                        extraFields: null
                    });
                }
            }
        }

        walk(folder, "");

        var outFile = File.write(out, true);
        var writer  = new Writer(outFile);
        writer.write(entries);
        outFile.close();
    }
}
