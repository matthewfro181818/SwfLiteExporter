package util;

import sys.io.File;
import sys.io.FileOutput;

class Logger {
    static var enabled = true;
    static var logPath = "export.log";
    static var out:FileOutput = null;

    public static function init(useLog:Bool):Void {
        enabled = useLog;
        if (!enabled) return;

        out = File.write(logPath, false); // overwrite
    }

    public static function log(msg:String):Void {
        Sys.println(msg);
        if (!enabled || out == null) return;

        out.writeString(msg + "\n");
        out.flush();
    }
}
