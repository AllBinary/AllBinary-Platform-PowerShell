# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypeData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    static [object] $instance = $null

    static LogConfigTypeData() {
        [LogConfigTypeData]::instance = [LogConfigTypeData]::new().jinit_LogConfigTypeData_0()
    }

    [void] initFields_LogConfigTypeData() {
        $this.NAME = 'LOG_CONFIG_TYPE_NAME'
        $this.DESCRIPTION = 'LOG_CONFIG_TYPE_DESCRIPTION'
    }
    static [object] getInstance_0() {
        return [LogConfigTypeData]::instance
        return $null
    }
    [object] jinit_LogConfigTypeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigTypeData()
        return $this
    }
}


