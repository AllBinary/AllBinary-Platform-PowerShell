# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadObjectUtil : JObject {
    [object] $NULL_PRIORITY_RUNNABLE = $null
    static [object] $instance = $null

    static ThreadObjectUtil() {
        [ThreadObjectUtil]::instance = [ThreadObjectUtil]::new().jinit_ThreadObjectUtil_0()
    }

    [void] initFields_ThreadObjectUtil() {
        $this.NULL_PRIORITY_RUNNABLE = [NullPriorityRunnable]::new().jinit_NullPriorityRunnable_0()
    }

    [object] jinit_ThreadObjectUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThreadObjectUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ThreadObjectUtil]::instance
        return $null
    }
    [void] notifyObject_1($anyType) {
        $anyType.notify_0()
    }
    [void] waitObject_1($anyType) {
        $anyType.wait_0()
    }
    [void] waitObjectFor_2($anyType, $delay) {
        [TsUtil]::getInstance_0().waitFor_2($anyType, $delay)
    }
    [void] processThread_1($runnable) {
        $thread = [Thread]::new().jinit_Thread_1($runnable)
        $thread.start_0()
    }
}


