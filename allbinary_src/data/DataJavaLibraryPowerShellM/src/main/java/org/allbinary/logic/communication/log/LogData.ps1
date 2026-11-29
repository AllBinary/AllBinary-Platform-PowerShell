# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogData : JObject {
    [object] $MAX = 0L
    [object] $extension = $null
    [object] $backupFileExt = $null
    [object] $ALLBINARY = $null
    [object] $NAME = $null
    [object] $DESCRIPTION = $null

    [void] initFields_LogData() {
        $this.MAX = 5000000L
        $this.extension = 'log'
        $this.backupFileExt = ((([AbPathData]::getInstance_0().EXTENSION_SEP + 'bak') + [AbPathData]::getInstance_0().EXTENSION_SEP) + 'txt')
        $this.ALLBINARY = 'allbinary'
        $this.NAME = 'LOG_NAME'
        $this.DESCRIPTION = 'LOG_DESCRIPTION'
    }

    [object] jinit_LogData_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogData()
        return $this
    }
}


