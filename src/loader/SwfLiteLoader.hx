package loader;

import swf.exporters.animate.AnimateLibrary;

class SwfLiteLoader {

    public static function load(
        path:String,
        ok:AnimateLibrary->Void,
        fail:String->Void
    ):Void {

        AnimateLibrary
            .loadFromFile(path)
            .onComplete(function(lib:AnimateLibrary) {
                ok(lib);
            })
            .onError(function(err) {
                fail(Std.string(err));
            });
    }
}
