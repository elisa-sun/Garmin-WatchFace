import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.WatchUi;

class TamagotchiView extends WatchUi.WatchFace {
    hidden var _petHungry;
    hidden var _petNeutral;
    hidden var _petFull;

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc as Dc) as Void {
        setLayout(Rez.Layouts.WatchFace(dc));
        _petHungry = WatchUi.loadResource(Rez.Drawables.PetHungry);
        _petNeutral = WatchUi.loadResource(Rez.Drawables.PetNeutral);
        _petFull = WatchUi.loadResource(Rez.Drawables.PetFull);
    }

    function onUpdate(dc as Dc) as Void {
        // Keep your existing time/layout drawing code
        View.onUpdate(dc);

        var info = ActivityMonitor.getInfo();
        var steps = (info != null && info.steps != null) ? info.steps : 0;

        // Use a fixed goal (e.g., 6000) or the user's Garmin daily stepGoal
        var feedGoal = (info != null && info.stepGoal != null && info.stepGoal > 0)
            ? info.stepGoal
            : 6000;

        var petBitmap = _petHungry;
        var statusText = "Hungry!";

        if (steps >= feedGoal) {
            petBitmap = _petFull;
            statusText = "Full & Happy";
        } else if (steps >= (feedGoal / 2)) {
            petBitmap = _petNeutral;
            statusText = "Snack Time";
        }

        // Center the sprite horizontally, placed in the lower half of the screen
        var x = (dc.getWidth() - petBitmap.getWidth()) / 2;
        var y = (dc.getHeight() * 0.58).toNumber();
        dc.drawBitmap(x, y, petBitmap);

        // Optional: show steps left to feed
        var remaining = (feedGoal - steps > 0) ? (feedGoal - steps) : 0;
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            dc.getWidth() / 2,
            y + petBitmap.getHeight() + 4,
            Graphics.FONT_XTINY,
            remaining > 0 ? (remaining + " steps to feed") : statusText,
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }
}