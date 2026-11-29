# Generated Code Do Not Modify
# package org.allbinary.time

class NoTimeDelayHelper : TimeDelayHelper {
    static [object] $SINGLETON = $null

    static NoTimeDelayHelper() {
        [NoTimeDelayHelper]::SINGLETON = [NoTimeDelayHelper]::new().jinit_NoTimeDelayHelper_0()
    }

    [void] initFields_NoTimeDelayHelper() {
    }
    [object] jinit_NoTimeDelayHelper_0() {
        $this.jinit_TimeDelayHelper_1(0)
        $this.initFields_NoTimeDelayHelper()
        return $this
    }
    [object] isTimeTNT_0() {
        return $true
        return $null
    }
    [object] isTimeSinceTNT_1($delay_l) {
        return $true
        return $null
    }
    [object] isTime_1($currentTime) {
        return $true
        return $null
    }
    [object] isTimeSince_2($delay_l, $currentTime) {
        return $true
        return $null
    }
}


