# Generated Code Do Not Modify
# package org.allbinary.string

class CommonStateStrings : JObject {
    [object] $CONTEXT = $null
    [object] $FINISH = $null
    [object] $CREATE = $null
    [object] $START = $null
    [object] $RESTART = $null
    [object] $RESUME = $null
    [object] $PAUSE = $null
    [object] $STOP = $null
    [object] $DESTROY = $null
    [object] $BIND = $null
    [object] $ON_SAVE_INSTANCE_STATE = $null
    [object] $ON_START_COMMAND = $null
    static [object] $instance = $null

    static CommonStateStrings() {
        [CommonStateStrings]::instance = [CommonStateStrings]::new().jinit_CommonStateStrings_0()
    }

    [void] initFields_CommonStateStrings() {
        $this.CONTEXT = 'Context: '
        $this.FINISH = 'finish'
        $this.CREATE = 'onCreate'
        $this.START = 'onStart'
        $this.RESTART = 'onRestart'
        $this.RESUME = 'onResume'
        $this.PAUSE = 'onPause'
        $this.STOP = 'onStop'
        $this.DESTROY = 'onDestroy'
        $this.BIND = 'onBind'
        $this.ON_SAVE_INSTANCE_STATE = 'onSaveInstanceState'
        $this.ON_START_COMMAND = 'onStartCommand'
    }

    [object] jinit_CommonStateStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommonStateStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [CommonStateStrings]::instance
        return $null
    }
}


