# Generated Code Do Not Modify
# package org.allbinary.thread

class NullThread : JObject {
    static [object] $NULL_THREAD = $null

    static NullThread() {
        [NullThread]::NULL_THREAD = [Thread]::new().jinit_Thread_2([NullRunnable]::getInstance_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
    }

    [void] initFields_NullThread() {
    }

    [object] jinit_NullThread_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullThread()
        return $this
    }
}


