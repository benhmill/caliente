import Toybox.Activity;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class calienteView extends WatchUi.DataField {
    // Calories burned in the current activity, updated by compute()
    hidden var mCaloriesBurned as Numeric;
    // Pint bitmap loaded once and reused every frame
    hidden var mPintBitmap as Graphics.BitmapReference or Null;

    function initialize() {
        DataField.initialize();
        mCaloriesBurned = 0.0f;
        mPintBitmap = null;
    }

    // Called by the system to update activity data ~once per second
    function compute(info as Activity.Info) {
        if (info has :calories && info.calories != null) {
            mCaloriesBurned = info.calories;
        }
    }

    // Called once per second to redraw the data field
    function onUpdate(dc as Dc) as Void {
        // Clear the screen with a black background
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        var screenW = dc.getWidth();
        var screenH = dc.getHeight();

        // --- Layout boxes ---
        // Image box takes top 80%, text box takes bottom 20%
        var imageBoxH = (screenH * 0.80).toNumber();
        var textBoxH = screenH - imageBoxH;

        // --- Image box ---
        // Padding is 5% of the image box height on all sides
        var imgPadding = (imageBoxH * 0.1).toNumber();
        var imgSize = (screenW < imageBoxH ? screenW : imageBoxH) - (imgPadding * 2);

        // Load the bitmap once — loadResource is expensive so we cache it
        if (mPintBitmap == null) {
            mPintBitmap = WatchUi.loadResource(Rez.Drawables.StoutPint) as Graphics.BitmapReference;
        }

        if (mPintBitmap != null) {
            var imgW = mPintBitmap.getWidth();
            var imgH = mPintBitmap.getHeight();

            // Scale to fit imgSize while preserving aspect ratio
            var scale = imgSize.toFloat() / (imgW > imgH ? imgW : imgH);
            var drawW = (imgW * scale).toNumber();
            var drawH = (imgH * scale).toNumber();

            // Center image within its box both horizontally and vertically
            var drawX = (screenW - drawW) / 2;
            var drawY = (imageBoxH - drawH) / 2;

            dc.drawScaledBitmap(drawX, drawY, drawW, drawH, mPintBitmap);
        }

        // --- Text box ---
        // Text centered within the bottom box, no padding needed
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            screenW / 2,
            imageBoxH + (textBoxH / 2),
            Graphics.FONT_SMALL,
            mCaloriesBurned.format("%d"),
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
        );

        // --- Debug borders ---
        dc.setColor(Graphics.COLOR_RED, Graphics.COLOR_TRANSPARENT);
        dc.drawRectangle(0, 0, screenW, imageBoxH);        // image box
        dc.drawRectangle(0, imageBoxH, screenW, textBoxH); // text box
    }
}