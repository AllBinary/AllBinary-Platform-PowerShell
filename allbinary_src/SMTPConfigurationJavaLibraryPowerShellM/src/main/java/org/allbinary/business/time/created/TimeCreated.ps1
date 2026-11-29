# Generated Code Do Not Modify
# package org.allbinary.business.time.created

class TimeCreated : Time {

    [void] initFields_TimeCreated() {
    }
    [object] jinit_TimeCreated_1([string]$time) {
        $this.jinit_Time_1([JLong]::parseLong_1($time))
        $this.initFields_TimeCreated()
        return $this
    }
    [object] jinit_TimeCreated_1([long]$time) {
        $this.jinit_Time_1($time)
        $this.initFields_TimeCreated()
        return $this
    }
}


