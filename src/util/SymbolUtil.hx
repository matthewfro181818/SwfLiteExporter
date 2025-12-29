package util;

import openfl.display.MovieClip;

class SymbolUtil {
    public static function detectAnimations(
        clip:MovieClip
    ):Map<String, Array<Int>> {

        var map = new Map<String, Array<Int>>();
        var current = "default";

        for (i in 0...clip.totalFrames) {
            clip.gotoAndStop(i + 1);

            if (clip.currentLabel != null)
                current = clip.currentLabel;

            if (!map.exists(current))
                map.set(current, []);

            map.get(current).push(i);
        }
        return map;
    }
}
