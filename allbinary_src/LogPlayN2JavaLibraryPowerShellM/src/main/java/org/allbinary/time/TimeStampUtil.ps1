# Generated Code Do Not Modify
# package org.allbinary.time

class TimeStampUtil : JObject {
    static [object] $instance = $null

    static TimeStampUtil() {
        [TimeStampUtil]::instance = [TimeStampUtil]::new().jinit_TimeStampUtil_0()
    }

    [void] initFields_TimeStampUtil() {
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
        $simpleDataFormat = [DateTimeFormat]::getFormat_1('yyyy-MM-dd HH:mm:ss.SSS')
        $date = [Date]::new().jinit_Date_0()
        return $simpleDataFormat.format_1($date)
        return $null
    }
}


