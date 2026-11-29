# Generated Code Do Not Modify
# package org.allbinary.time

class TimeUtil : JObject {
    static [object] $instance = $null
    static [object] $calendar = $null

    static TimeUtil() {
        [TimeUtil]::instance = [TimeUtil]::new().jinit_TimeUtil_0()
        [TimeUtil]::calendar = [Calendar]::getInstance_0()
    }

    [void] initFields_TimeUtil() {
    }

    [object] jinit_TimeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimeUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [TimeUtil]::instance
        return $null
    }
    [void] setCalendar_5($calendar_l, $yearString, $monthString, $dayString, $hourString) {
        $year = $yearString.intValue_0()
        $month = $monthString.intValue_0()
        $day = $dayString.intValue_0()
        $hour = $hourString.intValue_0()
        $calendar_l.set_5($year, $month, $day, $hour, 0)
    }
    [void] setCalendarWithTime_7($calendar_l, $yearString, $monthString, $dayString, $hourString, $minuteString, $secondString) {
        $year = $yearString.intValue_0()
        $month = $monthString.intValue_0()
        $day = $dayString.intValue_0()
        $hour = $hourString.intValue_0()
        $minute = $minuteString.intValue_0()
        $second = $secondString.intValue_0()
        $calendar_l.set_6($year, $month, $day, $hour, $minute, $second)
    }
    [void] setExpirationCalendar_7($calendar_l, $yearsString, $monthsString, $daysString, $hoursString, $minutesString, $secondsString) {
        $year = [JR]::i32($calendar_l.get_1([Calendar]::YEAR) + $yearsString.intValue_0())
        $month = [JR]::i32($calendar_l.get_1([Calendar]::MONTH) + $monthsString.intValue_0())
        $day = [JR]::i32($calendar_l.get_1([Calendar]::DAY_OF_MONTH) + $daysString.intValue_0())
        $hour = [JR]::i32($calendar_l.get_1([Calendar]::HOUR) + $hoursString.intValue_0())
        $minute = [JR]::i32($calendar_l.get_1([Calendar]::MINUTE) + $minutesString.intValue_0())
        $second = [JR]::i32($calendar_l.get_1([Calendar]::SECOND) + $secondsString.intValue_0())
        $calendar_l.set_6($year, $month, $day, $hour, $minute, $second)
    }
    [object] getTotalTime_6($yearString, $monthString, $dayString, $hourString, $minuteString, $secondString) {
        $time = [TimeUtil]::calendar.getTimeInMillis_0()
        $this.setExpirationCalendar_7([TimeUtil]::calendar, $yearString, $monthString, $dayString, $hourString, $minuteString, $secondString)
        $timeDelta = [TimeUtil]::calendar.getTimeInMillis_0()
        return [JR]::i64($timeDelta - $time)
        return $null
    }
}


