# Generated Code Do Not Modify
# package org.allbinary.time

class TimeDelayHelper : JObject {
    [object] $startTime = 0L
    [object] $elapsedTimeAtPause = 0L
    [object] $delay = 0

    [void] initFields_TimeDelayHelper() {
        $this.startTime = [long]([JR]::i32(-1))
        $this.elapsedTimeAtPause = [JLong]::MIN_VALUE
    }
    [object] jinit_TimeDelayHelper_1($delay_l) {
        $this.jinit_JObject_0()
        $this.initFields_TimeDelayHelper()
        $this.delay = $delay_l
        $this.setStartTimeTNT_0()
        return $this
    }
    [object] isTimeTNT_0() {
        $currentTime = [JSystem]::currentTimeMillis_0()
        if (([JR]::i64($currentTime - $this.startTime) -gt [long]($this.delay))) {
            $this.startTime = $currentTime
            return $true
        }
        return $false
        return $null
    }
    [object] isTimeSinceTNT_1($delay_l) {
        $currentTime = [JSystem]::currentTimeMillis_0()
        if (([JR]::i64($currentTime - $this.startTime) -gt [long]($delay_l))) {
            $this.startTime = $currentTime
            return $true
        }
        return $false
        return $null
    }
    [object] isTime_1($currentTime) {
        if (([JR]::i64($currentTime - $this.startTime) -gt [long]($this.delay))) {
            $this.startTime = $currentTime
            return $true
        }
        return $false
        return $null
    }
    [object] isTimeWithoutReset_1($currentTime) {
        if (([JR]::i64($currentTime - $this.startTime) -gt [long]($this.delay))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isTimeSince_2($delay_l, $currentTime) {
        if (([JR]::i64($currentTime - $this.startTime) -gt [long]($this.delay))) {
            $this.startTime = $currentTime
            return $true
        }
        return $false
        return $null
    }
    [object] getElapsedTNT_0() {
        return [JR]::i64([JSystem]::currentTimeMillis_0() - $this.startTime)
        return $null
    }
    [object] getElapsed_1($currentTime) {
        return [JR]::i64($currentTime - $this.startTime)
        return $null
    }
    [object] isElapsed_2($currentTime, $time) {
        if (($this.getElapsed_1($currentTime) -gt $time)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isElapsedTNT_1($time) {
        if (($this.getElapsedTNT_0() -gt $time)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] setStartTime_1($startTime_l) {
        $this.startTime = $startTime_l
    }
    [object] getStartTime_0() {
        return $this.startTime
        return $null
    }
    [void] setStartTimeTNT_0() {
        $this.startTime = [JSystem]::currentTimeMillis_0()
    }
    [void] pause_0() {
        $this.elapsedTimeAtPause = $this.getElapsedTNT_0()
        $this.startTime = [JLong]::MAX_VALUE
    }
    [object] resume_0() {
        if (($this.elapsedTimeAtPause -ne [JLong]::MIN_VALUE)) {
            $this.startTime = [JR]::i64([JSystem]::currentTimeMillis_0() + $this.elapsedTimeAtPause)
            $this.elapsedTimeAtPause = [JLong]::MIN_VALUE
            $this.setStartTimeTNT_0()
            return $true
        }
        return $false
        return $null
    }
    [object] toStringAt_1($currentTime) {
        $elapsed = $this.getElapsed_1($currentTime)
        if (($elapsed -gt 0L)) {
            $commonLabels = [CommonLabels]::getInstance_0()
            $elapsedAsString = [JLong]::toString_1($elapsed)
            return [StringMaker]::new().jinit_StringMaker_0().append_1($commonLabels.START).appendlong_1($this.startTime).append_1($commonLabels.CURRENT).appendlong_1($currentTime).append_1($commonLabels.ELAPSED).append_1($elapsedAsString).toString_0()
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
    [object] toString_0() {
        $currentTime = [JSystem]::currentTimeMillis_0()
        $elapsed = $this.getElapsed_1($currentTime)
        if (($elapsed -gt 0L)) {
            $commonLabels = [CommonLabels]::getInstance_0()
            $elapsedAsString = [JLong]::toString_1($elapsed)
            return [StringMaker]::new().jinit_StringMaker_0().append_1($commonLabels.START).appendlong_1($this.startTime).append_1($commonLabels.CURRENT).appendlong_1($currentTime).append_1($commonLabels.ELAPSED).append_1($elapsedAsString).toString_0()
        } else {
            return [StringUtil]::getInstance_0().EMPTY_STRING
        }
        return $null
    }
}


