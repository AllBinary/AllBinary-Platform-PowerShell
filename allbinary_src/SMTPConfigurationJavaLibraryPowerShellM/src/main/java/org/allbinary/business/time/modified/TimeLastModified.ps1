# Generated Code Do Not Modify
# package org.allbinary.business.time.modified

class TimeLastModified : Time {

    [void] initFields_TimeLastModified() {
    }
    [object] jinit_TimeLastModified_1([string]$time) {
        $this.jinit_Time_1([JLong]::parseLong_1($time))
        $this.initFields_TimeLastModified()
        return $this
    }
    [object] jinit_TimeLastModified_1([long]$time) {
        $this.jinit_Time_1($time)
        $this.initFields_TimeLastModified()
        return $this
    }
}


