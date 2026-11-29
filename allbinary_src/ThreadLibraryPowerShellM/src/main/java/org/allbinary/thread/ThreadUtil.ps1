# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadUtil : JObject {
    [object] $logUtil = $null
    [object] $JOIN = $null
    static [object] $instance = $null

    static ThreadUtil() {
        [ThreadUtil]::instance = [ThreadUtil]::new().jinit_ThreadUtil_0()
    }

    [void] initFields_ThreadUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.JOIN = 'join'
    }

    [object] jinit_ThreadUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThreadUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ThreadUtil]::instance
        return $null
    }
    [object] isRunning_1($thread) {
        if (((-not [JR]::isNull($thread)) -and $thread.isAlive_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] join_1($thread) {
        if ([ThreadUtil]::getInstance_0().isRunning_1($thread)) {
            $this.logUtil.putF_3('Waiting for Thread To Join/End', $this, $this.JOIN)
            $thread.join_0()
        }
    }
}


