# Generated Code Do Not Modify
# package org.allbinary.media.audio

class PlayerComposite : JObject {
    static [string] $jinterfaces = ' Controllable Player '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $player = $null
    [object] $timeElapsedHelper = $null
    [object] $gameTickTimeDelayHelper = $null

    [void] initFields_PlayerComposite() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.timeElapsedHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
        $this.gameTickTimeDelayHelper = [GameTickTimeDelayHelperFactory]::getInstance_0()
    }
    [object] jinit_PlayerComposite_2($player_l, $repeatTime) {
        $this.jinit_JObject_0()
        $this.initFields_PlayerComposite()
        $this.player = $player_l
        $this.timeElapsedHelper.delay = $repeatTime
        return $this
    }
    [void] addPlayerListener_1($playerListener) {
        $this.player.addPlayerListener_1($playerListener)
    }
    [void] removePlayerListener_1($playerListener) {
        $this.player.removePlayerListener_1($playerListener)
    }
    [void] close_0() {
        $this.player.close_0()
    }
    [void] deallocate_0() {
        $this.player.deallocate_0()
    }
    [object] getContentType_0() {
        return $this.player.getContentType_0()
        return $null
    }
    [object] getDuration_0() {
        return $this.player.getDuration_0()
        return $null
    }
    [object] getMediaTime_0() {
        return $this.player.getMediaTime_0()
        return $null
    }
    [void] prefetch_0() {
        try {
            $this.player.prefetch_0()
        } catch {
            $jcaughtN80440 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80440, [Exception])) {
                $e = $jcaughtN80440
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'prefetch', $e)
            } else {
                throw $jcaughtN80440
            }
        }
    }
    [void] realize_0() {
        try {
            $this.player.realize_0()
        } catch {
            $jcaughtN80605 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80605, [Exception])) {
                $e = $jcaughtN80605
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'realize', $e)
            } else {
                throw $jcaughtN80605
            }
        }
    }
    [object] getState_0() {
        return $this.player.getState_0()
        return $null
    }
    [void] setLoopCount_1($count) {
        $this.player.setLoopCount_1($count)
    }
    [object] setMediaTime_1($now) {
        try {
            return $this.player.setMediaTime_1($now)
        } catch {
            $jcaughtN80912 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80912, [Exception])) {
                $e = $jcaughtN80912
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'setMediaTime', $e)
            return [long]([JR]::i32(-1))
            } else {
                throw $jcaughtN80912
            }
        }
        return $null
    }
    [void] start_0() {
        try {
            if ($this.timeElapsedHelper.isTime_1($this.gameTickTimeDelayHelper.startTime)) {
                $this.player.start_0()
            }
        } catch {
            $jcaughtN81168 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81168, [Exception])) {
                $e = $jcaughtN81168
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.START_METHOD_NAME, $e)
            } else {
                throw $jcaughtN81168
            }
        }
    }
    [void] stop_0() {
        try {
            $this.player.stop_0()
        } catch {
            $jcaughtN81400 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81400, [Exception])) {
                $e = $jcaughtN81400
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'stop', $e)
            } else {
                throw $jcaughtN81400
            }
        }
    }
    [object] getControl_1($controlType) {
        return $this.player.getControl_1($controlType)
        return $null
    }
    [object] getControls_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] setVolume_2($leftVolume, $rightVolume) {
        $controllable2 = ($this.player)
        $controllable2.setVolume_2($leftVolume, $rightVolume)
    }
    [object] getPlayerP_0() {
        return $this.player
        return $null
    }
}


