# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log

class LogBuffer : JObject {
    [object] $logUtil = $null
    [object] $logEntryVector = $null

    [void] initFields_LogBuffer() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LogBuffer_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogBuffer()
        $this.logEntryVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [void] add_1($log) {
        $this.logEntryVector.add_1($log)
    }
    [void] logAll_0() {
        $size = $this.logEntryVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $log = $this.logEntryVector.get_1($index)
            $this.logUtil.putL_1($log)
        }
    }
}


