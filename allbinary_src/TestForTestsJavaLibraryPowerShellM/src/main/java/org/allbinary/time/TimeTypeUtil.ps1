# Generated Code Do Not Modify
# package org.allbinary.time

class TimeTypeUtil : JObject {
    [object] $NIGHT = $null
    [object] $DAY = $null
    static [object] $instance = $null

    static TimeTypeUtil() {
        [TimeTypeUtil]::instance = [TimeTypeUtil]::new().jinit_TimeTypeUtil_0()
    }

    [void] initFields_TimeTypeUtil() {
        $this.NIGHT = 'Night'
        $this.DAY = 'Day'
    }

    [object] jinit_TimeTypeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TimeTypeUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [TimeTypeUtil]::instance
        return $null
    }
    [object] isNight_0() {
        $hoursOfDay = $this.getHourOfDay_0()
        return (($hoursOfDay -lt 6) -or ($hoursOfDay -gt 18))
        return $null
    }
    [object] getHourOfDay_0() {
        $calendar = [Calendar]::getInstance_0()
        return $calendar.get_1([Calendar]::HOUR_OF_DAY)
        return $null
    }
    [object] getNightOrDay_0() {
        return $(if ($this.isNight_0()) { ,($this.NIGHT) } else { ,($this.DAY) })
        return $null
    }
    [object] getHourOfDay_1($timeInMillis) {
        $calendar = [Calendar]::getInstance_0()
        $calendar.setTimeInMillis_1($timeInMillis)
        return $calendar.get_1([Calendar]::HOUR_OF_DAY)
        return $null
    }
    [object] isNight_1($timeInMillis) {
        $hoursOfDay = $this.getHourOfDay_1($timeInMillis)
        return (($hoursOfDay -lt 6) -or ($hoursOfDay -gt 18))
        return $null
    }
    [object] getNightOrDay_1($timeInMillis) {
        return $(if ($this.isNight_1($timeInMillis)) { ,($this.NIGHT) } else { ,($this.DAY) })
        return $null
    }
}


