import Toybox.Graphics;
import Toybox.Lang;

/*
 * Layout utilities
 */
module LayoutHelpers {

    // size scaled to screen
    function scaledSize(dc as Dc, ratio as Float) as Number {
        var w = dc.getWidth();
        var h = dc.getHeight();

        if (w < h) {
            return (w * ratio) as Number;
        } else {
            return (h * ratio) as Number;
        }
    }

    // center X
    function centerX(dc as Dc, size as Number) as Number {
        return (dc.getWidth() - size) / 2;
    }

    // center Y
    function centerY(dc as Dc, size as Number) as Number {
        return (dc.getHeight() - size) / 2;
    }

    // text Y below element
    function textBelow(y as Number, size as Number, padding as Number) as Number {
        return y + size + padding;
    }
}

/*
 * Text formatting utilities
 */
module TextHelpers {

    // format number
    function formatNumber(value as Number, precision as Number) as String {

        if (precision == 0) {
            return value.format("%.0f");
        } else if (precision == 1) {
            return value.format("%.1f");
        } else if (precision == 2) {
            return value.format("%.2f");
        }

        return value.format("%.0f");
    }
}