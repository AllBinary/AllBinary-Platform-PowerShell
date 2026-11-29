# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me

class StatusFactory : JObject {
    [object] $logUtil = $null
    [object] $SETSTATUS = $null
    [object] $STATUS_LABEL = $null
    static [object] $instance = $null

    static StatusFactory() {
        [StatusFactory]::instance = [StatusFactory]::new().jinit_StatusFactory_0()
    }

    [void] initFields_StatusFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.SETSTATUS = 'setStatus'
        $this.STATUS_LABEL = 'Status: '
    }

    [object] jinit_StatusFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StatusFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [StatusFactory]::instance
        return $null
    }
    [void] setStatusNoLog_1($status) {
        [MyFrame]::statusJLabel.setText_1($status)
    }
    [void] setStatus_1($status) {
        $this.setStatusNoLog_1($status)
        $this.logUtil.putF_3(($this.STATUS_LABEL + $status), $this, $this.SETSTATUS)
    }
}


