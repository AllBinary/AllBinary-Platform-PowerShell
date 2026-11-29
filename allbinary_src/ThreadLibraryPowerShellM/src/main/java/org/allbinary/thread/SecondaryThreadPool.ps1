# Generated Code Do Not Modify
# package org.allbinary.thread

class SecondaryThreadPool : ThreadPool {
    static [object] $instance = $null

    static SecondaryThreadPool() {
        [SecondaryThreadPool]::instance = [SecondaryThreadPool]::new().jinit_SecondaryThreadPool_3('Secondary', 1, [ThreadPool]::NORMAL_PRIORITY)
    }

    [void] initFields_SecondaryThreadPool() {
    }
    static [object] getInstance_0() {
        return [SecondaryThreadPool]::instance
        return $null
    }
    [object] jinit_SecondaryThreadPool_3($poolName_l, $numThreads_l, $priority_l) {
        $this.jinit_ThreadPool_3($poolName_l, $numThreads_l, $priority_l)
        $this.initFields_SecondaryThreadPool()
        return $this
    }
    [void] runTask_1($task) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([StringUtil]::getInstance_0().toString_1($task)).appendlong_1([JSystem]::currentTimeMillis_0()).toString_0(), $this, $this.threadPoolStrings.ADD_TASK)
        ([ThreadPool]$this).runTask_1($task)
    }
    [void] startTask_1($task) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.threadPoolStrings.START_TASK).append_1([StringUtil]::getInstance_0().toString_1($task)).appendlong_1([JSystem]::currentTimeMillis_0()).toString_0(), $this, $this.commonStrings.RUN)
    }
    [void] completedTask_1($task) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.threadPoolStrings.COMPLETE_TASK).append_1([StringUtil]::getInstance_0().toString_1($task)).appendlong_1([JSystem]::currentTimeMillis_0()).toString_0(), $this, $this.commonStrings.RUN)
    }
}


