# Generated Code Do Not Modify
# package org.allbinary.time

class GameTickTimeDelayHelper : JObject {
    [object] $timeDelta = 0L
    [object] $startTime = 0L
    [object] $lastStartTime = 0L

    [void] initFields_GameTickTimeDelayHelper() {
    }
    [object] jinit_GameTickTimeDelayHelper_1($startTime_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameTickTimeDelayHelper()
        $this.startTime = $startTime_l
        $this.lastStartTime = 0L
        return $this
    }
    [object] setStartTime_0() {
        $this.startTime = [JSystem]::currentTimeMillis_0()
        return $this.startTime
        return $null
    }
    [void] loop_0() {
        if (($this.lastStartTime -eq [JLong]::MIN_VALUE)) {
            $this.timeDelta = 0L
        } else {
            $this.timeDelta = [JR]::i64([JSystem]::currentTimeMillis_0() - $this.lastStartTime)
        }
    }
    [object] getTimeFromStart_0() {
        return [JR]::i64($this.startTime - $this.lastStartTime)
        return $null
    }
}


