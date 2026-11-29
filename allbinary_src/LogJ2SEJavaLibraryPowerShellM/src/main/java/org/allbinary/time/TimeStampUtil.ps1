# Generated Code Do Not Modify
# package org.allbinary.time

class TimeStampUtil : JObject {
    [object] $simpleDataFormat = $null
    static [object] $instance = $null

    static TimeStampUtil() {
        [TimeStampUtil]::instance = [TimeStampUtil]::new().jinit_TimeStampUtil_0()
    }

    [void] initFields_TimeStampUtil() {
        $this.simpleDataFormat = [SimpleDateFormat]::new().jinit_SimpleDateFormat_1('yyyy-MM-dd HH:mm:ss.SSS')
    }
    static [object] getInstance_0() {
        return [TimeStampUtil]::instance
        return $null
    }
    [object] jinit_TimeStampUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimeStampUtil()
        return $this
    }
    [object] getAsString_0() {
        $calendar = [Calendar]::getInstance_0()
        $date = $calendar.getTime_0()
        return $this.simpleDataFormat.format_1($date)
        return $null
    }
}


