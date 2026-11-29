# Generated Code Do Not Modify
# package org.allbinary.thread

class PooledThread : Thread {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $threadObjectUtil = $null
    [object] $threadPool = $null
    [object] $INTERRUPT_EXCEPTION = $null

    [void] initFields_PooledThread() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.threadObjectUtil = [ThreadObjectUtil]::getInstance_0()
        $this.INTERRUPT_EXCEPTION = 'Exit InterruptedException'
    }
    [object] jinit_PooledThread_1($threadPool_l) {
        $this.jinit_Thread_1($threadPool_l.createName_0())
        $this.initFields_PooledThread()
        $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        $this.threadPool = $threadPool_l
        return $this
    }
    [void] run_0() {
        $this.threadPool.threadStarted_0()
        while ($true) {
            $task2 = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
            try {
                $task2 = $this.threadPool.getTask_0()
                $this.threadPool.runningTask = $true
                $this.threadPool.startTask_1($task2)
            } catch {
                $jcaughtN70014 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70014, [InterruptedException])) {
                    $ex = $jcaughtN70014
                $logUtil_l = [LogUtil]::getInstance_0()
                $logUtil_l.putF_3($this.INTERRUPT_EXCEPTION, $this, $this.commonStrings.RUN)
                break
                } else {
                    throw $jcaughtN70014
                }
            }
            if (([JR]::eq($task2, $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))) {
                break
            }
            try {
                $task2.run_0()
                $this.threadPool.completedTask_1($task2)
                $this.threadPool.runningTask = $false
            } catch {
                $jcaughtN70317 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70317, [Exception])) {
                    $e = $jcaughtN70317
                $logUtil_l = [LogUtil]::getInstance_0()
                $logUtil_l.put_4([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.EXCEPTION_LABEL).append_1([StringUtil]::getInstance_0().toString_1($task2)).toString_0(), $this, $this.commonStrings.RUN, $e)
                } else {
                    throw $jcaughtN70317
                }
            }
        }
        $this.threadPool.threadStopped_0()
    }
}


