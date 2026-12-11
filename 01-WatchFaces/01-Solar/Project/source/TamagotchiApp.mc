import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class TamagotchiApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // Called on application start up
    function onStart(state as Dictionary?) as Void {
    }

    // Called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new TamagotchiView() ];
    }

}

function getApp() as TamagotchiApp {
    return Application.getApp() as TamagotchiApp;
}