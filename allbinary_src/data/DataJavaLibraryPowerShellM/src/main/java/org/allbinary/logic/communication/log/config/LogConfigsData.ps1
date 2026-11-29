# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config

class LogConfigsData : JObject {
    [object] $NAME = $null
    static [object] $instance = $null

    static LogConfigsData() {
        [LogConfigsData]::instance = [LogConfigsData]::new().jinit_LogConfigsData_0()
    }

    [void] initFields_LogConfigsData() {
        $this.NAME = 'LOG_CONFIGS_NAME'
    }

    [object] jinit_LogConfigsData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigsData()
        return $this
    }
    static [object] getInstance_0() {
        return [LogConfigsData]::instance
        return $null
    }
}


