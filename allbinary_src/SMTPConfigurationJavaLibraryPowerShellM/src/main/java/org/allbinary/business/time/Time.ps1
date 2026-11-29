# Generated Code Do Not Modify
# package org.allbinary.business.time

class Time : JObject {
    [object] $timeLong = $null

    [void] initFields_Time() {
    }
    [object] jinit_Time_1([string]$time) {
        $this.jinit_JObject_0()
        $this.initFields_Time()
        $this.timeLong = $time
        return $this
    }
    [object] jinit_Time_1([long]$time) {
        $this.jinit_JObject_0()
        $this.initFields_Time()
        $this.timeLong = $time
        return $this
    }
    [object] getLong_0() {
        return $this.timeLong
        return $null
    }
    [object] getlong_0() {
        return $this.timeLong.longValue_0()
        return $null
    }
    [object] toString_0() {
        return $this.getLong_0().toString_0()
        return $null
    }
}


