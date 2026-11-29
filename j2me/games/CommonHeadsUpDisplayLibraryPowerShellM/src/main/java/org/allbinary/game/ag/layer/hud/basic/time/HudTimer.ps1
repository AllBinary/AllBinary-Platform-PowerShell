# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.time

class HudTimer : JObject {
    [object] $startTime = 0L
    [object] $hundredthTime = 0L
    [object] $maxTime = 0L
    [object] $modifier = 0L
    [object] $hundrethsString = $null
    [object] $totalDigits = 0
    [object] $primitiveLongUtil = $null
    [object] $MAX = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_HudTimer() {
        $this.startTime = [long]([JR]::i32(-1))
        $this.hundrethsString = [PrimitiveLongSingleton]::getInstance_0().ZERO
        $this.totalDigits = 1
        $this.MAX = [int[]]@(76, 79, 76)
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_HudTimer_1($maxTime_l) {
        $this.jinit_JObject_0()
        $this.initFields_HudTimer()
        $this.primitiveLongUtil = [PrimitiveLongUtil]::createPowerOfTen_1($maxTime_l)
        $this.maxTime = [long]($maxTime_l)
        return $this
    }
    [void] start_0() {
        $this.hundredthTime = 0L
        $this.startTime = $this.gameTickTimeDelayHelper.startTime
    }
    [object] get_0() {
        return $this.hundredthTime
        return $null
    }
    [void] update_0() {
        $lastLowerTime = $this.hundredthTime
        $currentTime = (((($this.modifier + $this.gameTickTimeDelayHelper.startTime)) - $this.startTime))
        if (($currentTime -lt 0L)) {
            $currentTime = 0L
        }
        $this.hundredthTime = [JR]::ldiv($currentTime, 100L)
        if (($this.hundredthTime -ge $this.maxTime)) {
            if (($this.startTime -gt 0L)) {
                $this.hundrethsString = $this.MAX
            }
        } elseif (($lastLowerTime -ne $this.hundredthTime)) {
            $this.hundrethsString = $this.primitiveLongUtil.getCharArray_1([JR]::i32($this.hundredthTime))
            $this.totalDigits = $this.primitiveLongUtil.getCurrentTotalDigits_0()
        }
    }
    [void] reduce_1($value) {
        $this.modifier = [JR]::i64($this.modifier - [long]($value))
    }
    [void] add_1($value) {
        $this.modifier = [JR]::i64($this.modifier + [long]($value))
    }
    [object] getTimeChars_0() {
        return $this.hundrethsString
        return $null
    }
    [object] getCurrentTotalDigits_0() {
        return $this.totalDigits
        return $null
    }
}


