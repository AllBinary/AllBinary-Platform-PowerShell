# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config

class LogConfigData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    [object] $FILE = $null
    static [object] $instance = $null

    static LogConfigData() {
        [LogConfigData]::instance = [LogConfigData]::new().jinit_LogConfigData_0()
    }

    [void] initFields_LogConfigData() {
        $this.NAME = 'LOG_CONFIG_NAME'
        $this.DESCRIPTION = 'LOG_CONFIG_DESCRIPTION'
        $this.FILE = 'LOG_CONFIG_FILE'
    }
    static [object] getInstance_0() {
        return [LogConfigData]::instance
        return $null
    }
    [object] jinit_LogConfigData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigData()
        return $this
    }
}


