# Generated Code Do Not Modify
# package org.allbinary.game

class Intermission : JObject {
    static [string] $jinterfaces = ' IntermissionInterface '
    [object] $enabled = $false
    [object] $timeElapsedHelper = $null
    [object] $intermissionEnableListener = $null

    [void] initFields_Intermission() {
        $this.timeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.intermissionEnableListener = [NullIntermissionEnableListener]::getInstance_0()
    }
    [object] jinit_Intermission_0() {
        $this.jinit_JObject_0()
        $this.initFields_Intermission()
        return $this
    }
    [void] setListener_1($enableListener) {
        $this.intermissionEnableListener = $enableListener
    }
    [object] getTimeDelayHelper_0() {
        return $this.timeElapsedHelper
        return $null
    }
    [void] setEnabled_1($enabled_l) {
        $this.enabled = $enabled_l
        if ($this.isEnabled_0()) {
            $this.getTimeDelayHelper_0().setStartTimeTNT_0()
        }
        $this.intermissionEnableListener.notifyIntermission_1($enabled_l)
    }
    [object] isEnabled_0() {
        return $this.enabled
        return $null
    }
}


