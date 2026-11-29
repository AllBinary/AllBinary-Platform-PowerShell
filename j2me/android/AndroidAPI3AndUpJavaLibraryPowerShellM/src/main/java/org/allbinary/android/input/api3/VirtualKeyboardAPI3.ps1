# Generated Code Do Not Modify
# package org.allbinary.android.input.api3

class VirtualKeyboardAPI3 : VirtualKeyboard {
    static [string] $jinterfaces = ' VirtualKeyboardEventListenerInterface '
    [object] $virtualKeyboard = $false
    [object] $activity = $null
    [object] $showVirtualKeyboardRunnable = $null
    [object] $hideVirtualKeyboardRunnable = $null
    static [object] $MAX_API = 0
    static [object] $MIN_API = 3

    static VirtualKeyboardAPI3() {
        [VirtualKeyboardAPI3]::MAX_API = [JInteger]::MAX_VALUE
    }

    [void] initFields_VirtualKeyboardAPI3() {
    }
    [object] jinit_VirtualKeyboardAPI3_1($activity_l) {
        $this.jinit_VirtualKeyboard_0()
        $this.initFields_VirtualKeyboardAPI3()
        $this.activity = $activity_l
        $this.showVirtualKeyboardRunnable = [ShowVirtualKeyboardRunnable]::new().jinit_ShowVirtualKeyboardRunnable_1($this.activity)
        $this.hideVirtualKeyboardRunnable = [HideVirtualKeyboardRunnable]::new().jinit_HideVirtualKeyboardRunnable_1($this.activity)
        $virtualKeyboardEventHandler = [VirtualKeyboardEventHandler]::getInstance_0()
        $virtualKeyboardEventHandler.removeAllListeners_0()
        $virtualKeyboardEventHandler.addListenerInterface_1($this)
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onVirtualKeyboardEvent_1($virtualKeyboardEvent) {
        $isShow = $virtualKeyboardEvent.getSource_0()
        if ($isShow.booleanValue_0()) {
            $this.showVirtualKeyboard_0()
        } else {
            $this.hideVirtualKeyboard_0()
        }
    }
    [void] forceHide_0() {
        $this.hideVirtualKeyboard_0()
    }
    [void] hide_0() {
        if ($this.virtualKeyboard) {
            $this.forceHide_0()
        }
    }
    [void] showVirtualKeyboard_0() {
        $this.activity.runOnUiThread_1($this.showVirtualKeyboardRunnable)
        $this.virtualKeyboard = $true
    }
    [void] hideVirtualKeyboard_0() {
        $this.activity.runOnUiThread_1($this.hideVirtualKeyboardRunnable)
        $this.virtualKeyboard = $false
    }
}


