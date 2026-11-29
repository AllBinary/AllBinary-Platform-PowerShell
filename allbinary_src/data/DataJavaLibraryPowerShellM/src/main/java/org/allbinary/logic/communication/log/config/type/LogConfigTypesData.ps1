# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

class LogConfigTypesData : JObject {
    [object] $NAME = $null
    [object] $DESCRIPTION = $null
    static [object] $instance = $null

    static LogConfigTypesData() {
        [LogConfigTypesData]::instance = [LogConfigTypesData]::new().jinit_LogConfigTypesData_0()
    }

    [void] initFields_LogConfigTypesData() {
        $this.NAME = 'LOG_CONFIG_TYPES_NAME'
        $this.DESCRIPTION = 'LOG_CONFIG_TYPES_DESCRIPTION'
    }

    [object] jinit_LogConfigTypesData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogConfigTypesData()
        return $this
    }
    static [object] getInstance_0() {
        return [LogConfigTypesData]::instance
        return $null
    }
}


