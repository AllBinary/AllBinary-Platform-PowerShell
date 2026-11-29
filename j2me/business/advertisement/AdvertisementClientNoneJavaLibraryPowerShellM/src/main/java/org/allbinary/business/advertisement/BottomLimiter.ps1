# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class BottomLimiter : JObject {
    [object] $bottom = 0
    [object] $deltaY = 0
    [object] $lower = 0
    [object] $higher = 0
    static [object] $instance = $null

    static BottomLimiter() {
        [BottomLimiter]::instance = [BottomLimiter]::new().jinit_BottomLimiter_0()
    }

    [void] initFields_BottomLimiter() {
    }
    static [object] getInstance_0() {
        return [BottomLimiter]::instance
        return $null
    }
    [object] jinit_BottomLimiter_0() {
        $this.jinit_JObject_0()
        $this.initFields_BottomLimiter()
        return $this
    }
    [void] init_2($lower_l, $higher_l) {
        $this.lower = $lower_l
        $this.higher = $higher_l
    }
    [void] update_0() {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $gameAdState = [GameAdStateFactory]::getInstance_0().getCurrentInstance_0()
        if ($gameAdState.isShowingAt_0()) {
            $this.deltaY = $this.higher
        } else {
            $this.deltaY = $this.lower
        }
        $this.bottom = [JR]::i32($displayInfo.getLastHeight_0() - $this.deltaY)
    }
    [object] getDeltaY_0() {
        return $this.deltaY
        return $null
    }
    [object] getBottom_0() {
        return $this.bottom
        return $null
    }
}


