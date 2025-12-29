package exporter;

import sys.io.File;
import sys.io.FileInput;
import haxe.io.Bytes;
import openfl.Assets;
import openfl.utils.AssetLibrary;
import swf.exporters.animate.AnimateLibrary;

class SwfLiteLoader
{
    public static function load(
        path:String,
        onComplete:AnimateLibrary->Void,
        onError:String->Void
    )
    {
        AnimateLibrary.loadFromFile(path)
            .onComplete(onComplete)
            .onError(function(e)
            {
                onError(Std.string(e));
            });
    }
}
