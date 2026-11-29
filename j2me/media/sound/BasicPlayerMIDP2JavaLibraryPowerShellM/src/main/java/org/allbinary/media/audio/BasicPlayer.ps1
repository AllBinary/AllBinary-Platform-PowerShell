# Generated Code Do Not Modify
# package org.allbinary.media.audio

class BasicPlayer : JObject {
    static [string] $jinterfaces = ' Player TimeBaseInterface Controllable2 '
    [object] $listenersList = $null
    [object] $timeBase = $null
    [object] $stateP = 0
    [object] $loopCountP = 0
    static [object] $CONTROL_TYPE = 'ToneControl'

    [void] initFields_BasicPlayer() {
        $this.listenersList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_BasicPlayer_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicPlayer()
        $this.setLoopCount_1(0)
        $this.setState_1([Player]::UNREALIZED)
        return $this
    }
    [object] getContentType_0() {
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [object] getControl_1($controlType) {
        return [NullControl]::new().jinit_NullControl_0()
        return $null
    }
    [object] getControls_0() {
        return [object[]]::new(0)
        return $null
    }
    [void] close_0() {
    }
    [void] addPlayerListener_1($playerListener) {
        if ((-not $this.listenersList.contains_1($playerListener))) {
            $this.listenersList.add_1($playerListener)
        }
    }
    [void] removePlayerListener_1($playerListener) {
        $this.listenersList.remove_1($playerListener)
    }
    [object] getState_0() {
        return $this.stateP
        return $null
    }
    [void] setState_1($state) {
        $this.stateP = $state
    }
    [object] getDuration_0() {
        return 0L
        return $null
    }
    [object] getMediaTime_0() {
        return 0L
        return $null
    }
    [object] getTimeBase_0() {
        return $this.timeBase
        return $null
    }
    [void] setTimeBase_1($timeBase_l) {
        $this.timeBase = $timeBase_l
    }
    [void] deallocate_0() {
    }
    [void] prefetch_0() {
    }
    [void] realize_0() {
    }
    [void] setLoopCount_1($count) {
        $this.loopCountP = $count
    }
    [object] getLoopCount_0() {
        return $this.loopCountP
        return $null
    }
    [object] setMediaTime_1($now) {
        return 0L
        return $null
    }
    [void] start_0() {
        $this.setState_1([Player]::STARTED)
    }
    [void] stop_0() {
        $this.setState_1([Player]::PREFETCHED)
    }
    [void] setVolume_2($leftVolume, $rightVolume) {
    }
}


