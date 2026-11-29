# Generated Code Do Not Modify
# package org.allbinary.business.time

class TimeData : JObject {
    [object] $NAME = $null
    [object] $START = $null
    [object] $END = $null
    static [object] $instance = $null

    static TimeData() {
        [TimeData]::instance = [TimeData]::new().jinit_TimeData_0()
    }

    [void] initFields_TimeData() {
        $this.NAME = 'TIME_NAME'
        $this.START = 'TIME_START'
        $this.END = 'TIME_END'
    }
    static [object] getInstance_0() {
        return [TimeData]::instance
        return $null
    }
    [object] jinit_TimeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimeData()
        return $this
    }
}


