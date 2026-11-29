# Generated Code Do Not Modify
# package org.allbinary.android.activity

class MidletActivityBase : Activity {
    static [string] $jinterfaces = ' GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface '

    [void] initFields_MidletActivityBase() {
    }

    [object] jinit_MidletActivityBase_0() {
        $this.jinit_Activity_0()
        $this.initFields_MidletActivityBase()
        return $this
    }
    [void] onGameFeatureChange_1($gameFeatureEvent) {
    }
    [void] onEvent_1($eventObject) {
    }
    [void] onGameInitialized_1($gameInitializedEvent) {
    }
    [void] onSetProgress_2($value, $text) {
    }
    [void] onDismissProgress_1($animationSequence) {
    }
    [void] onShowProgress_2($indeterminate, $animationSequence) {
    }
    [object] getRootView_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getView_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setKeyInputView_1($keyInputView) {
    }
    [object] onGenericMotionEvent_1($event_) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


