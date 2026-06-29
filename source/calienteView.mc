import Toybox.Activity;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class calienteView extends WatchUi.DataField {
    // Calories burned in the current activity, updated by compute()
    hidden var mCaloriesBurned as Numeric;
    // Bitmap for the current stage, reloaded only when stage changes
    hidden var mBitmap as Graphics.BitmapReference or Null;
    // Track current stage index to avoid reloading every frame
    hidden var mCurrentStage as Number;
    // Current asset type (e.g. "pint", "martini")
    hidden var mAsset as String;

    function initialize() {
        DataField.initialize();
        mCaloriesBurned = 0.0f;
        mBitmap = null;
        mCurrentStage = -1;
        mAsset = "pint";
    }

    // Called by the system to update activity data ~once per second
    function compute(info as Activity.Info) {
        if (info has :calories && info.calories != null) {
            mCaloriesBurned = info.calories;
        }
    }

    // Returns stage index 0-4 for a given completion 0.0-1.0
    function getStageIndex(completion as Float) as Number {
        if (completion < 0.25)      { return 0; }
        else if (completion < 0.50) { return 1; }
        else if (completion < 0.75) { return 2; }
        else if (completion < 1.0)  { return 3; }
        else                        { return 4; }
    }

    // Returns the drawable resource id for the given asset and stage
    function getDrawable(asset as String, stage as Number) as ResourceId {
        // if (asset.equals("martini")) {
        //     switch (stage) {
        //         case 0: return Rez.Drawables.Martini0;
        //         case 1: return Rez.Drawables.Martini25;
        //         case 2: return Rez.Drawables.Martini50;
        //         case 3: return Rez.Drawables.Martini75;
        //         default: return Rez.Drawables.Martini100;
        //     }
        // }
        // Default: pint
        switch (stage) {
            case 0: return Rez.Drawables.Pint0;
            case 1: return Rez.Drawables.Pint25;
            case 2: return Rez.Drawables.Pint50;
            case 3: return Rez.Drawables.Pint75;
            default: return Rez.Drawables.Pint100;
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
        var imgPadding = (imageBoxH * 0.05).toNumber();
        var imgSize = (screenW < imageBoxH ? screenW : imageBoxH) - (imgPadding * 2);

        // --- Completion logic ---
        var target = 500.0;

        // How many full items have been earned
        var itemsComplete = (mCaloriesBurned.toFloat() / target).toNumber();

        // Fractional progress toward the next item (0.0-1.0)
        var completion = (mCaloriesBurned.toFloat() / target) - itemsComplete.toFloat();

        // Grace period: show full image briefly after completing an item
        // 0.05 threshold = ~5% of target calories (25 cals at 500 target)
        if (completion < 0.05 && itemsComplete > 0) {
            completion = 1.0;
        }

        // Only reload bitmap if the stage has changed
        var stage = getStageIndex(completion);
        if (stage != mCurrentStage) {
            mCurrentStage = stage;
            mBitmap = WatchUi.loadResource(getDrawable(mAsset, stage)) as Graphics.BitmapReference;
        }

        if (mBitmap != null) {
            var imgW = mBitmap.getWidth();
            var imgH = mBitmap.getHeight();

            // Scale to fit imgSize while preserving aspect ratio
            var scale = imgSize.toFloat() / (imgW > imgH ? imgW : imgH);
            var drawW = (imgW * scale).toNumber();
            var drawH = (imgH * scale).toNumber();

            // Center image within its box
            var drawX = (screenW - drawW) / 2;
            var drawY = (imageBoxH - drawH) / 2;

            dc.drawScaledBitmap(drawX, drawY, drawW, drawH, mBitmap);
        }

        // --- Text box ---
        // Show total number of full items completed
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            screenW / 2,
            imageBoxH + (textBoxH / 2),
            Graphics.FONT_SMALL,
            itemsComplete.format("%d"),
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
        );
    }
}