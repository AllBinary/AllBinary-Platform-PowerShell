# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadPool : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $NULL_RUNNABLE = $null
    [object] $threadPoolStrings = $null
    [object] $threadObjectUtil = $null
    [object] $poolName = $null
    [object] $priority = 0
    [object] $isAlive = $false
    [object] $taskQueue = $null
    [object] $threadID = 0
    [object] $numThreads = 0
    [object] $runningTask = $false
    static [object] $ROOT_NAME = '-PooledThread-'
    static [object] $NORMAL_PRIORITY = 0

    static ThreadPool() {
        [ThreadPool]::NORMAL_PRIORITY = [Thread]::NORM_PRIORITY
    }

    [void] initFields_ThreadPool() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.NULL_RUNNABLE = [NullRunnable]::getInstance_0()
        $this.threadPoolStrings = [ThreadPoolStrings]::getInstance_0()
        $this.threadObjectUtil = [ThreadObjectUtil]::getInstance_0()
        $this.isAlive = $false
        $this.taskQueue = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
    }
    [object] jinit_ThreadPool_3($poolName_l, $numThreads_l, $priority_l) {
        $this.jinit_JObject_0()
        $this.initFields_ThreadPool()
        $this.poolName = $poolName_l
        $this.priority = $priority_l
        $this.numThreads = $numThreads_l
        return $this
    }
    [void] init_0() {
        if ((-not $this.isAlive)) {
            $this.isAlive = $true
            $this.taskQueue = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $pooledThread = $null
            $i = 0
            for (; ($i -lt $this.numThreads); $i++) {
                $pooledThread = [PooledThread]::new().jinit_PooledThread_1($this)
                $pooledThread.setPriority_1($this.priority)
                $pooledThread.start_0()
            }
        }
    }
    [void] runAPriorityTask_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] runTaskWithPriority_1($task) {
        if ($true) {
            if ((-not $this.isAlive)) {
                $this.init_0()
            }
            if ((-not [JR]::isNull($task))) {
                $size = $this.taskQueue.size_0()
                $runnable = $null
                $lowerPriorityRunnable = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $runnable = $this.taskQueue.get_1($index)
                    if (($runnable.getPriority_0() -gt $task.getPriority_0())) {
                        $lowerPriorityRunnable = $runnable
                        break
                    }
                }
                if (([JR]::eq($lowerPriorityRunnable, $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))) {
                    $this.taskQueue.add_1($task)
                } else {
                    $index = $this.taskQueue.indexOf_1($lowerPriorityRunnable)
                    $this.taskQueue.addAt_2($index, $task)
                }
                $this.notify_0()
            }
        }
    }
    [void] runTask_1($task) {
        if ($true) {
            if ((-not $this.isAlive)) {
                $this.init_0()
            }
            if ((-not [JR]::isNull($task))) {
                $this.taskQueue.add_1($task)
                $this.notify_0()
            }
        }
    }
    [object] getTask_0() {
        if ($true) {
            while (($this.taskQueue.size_0() -eq 0)) {
                if ((-not $this.isAlive)) {
                    return $this.NULL_RUNNABLE
                }
                $this.wait_0()
            }
            $runnable = $this.taskQueue.removeAt_1(0)
            return $runnable
        }
        return $null
    }
    [void] clear_0() {
        if ($true) {
            if ($this.isAlive) {
                $this.taskQueue.clear_0()
            }
        }
    }
    [void] close_0() {
        if ($true) {
            if ($this.isAlive) {
                $this.isAlive = $false
                $this.taskQueue.clear_0()
            }
        }
    }
    [void] join_0() {
        if ($true) {
            $this.isAlive = $false
            $this.taskQueue.clear_0()
            $this.notifyAll_0()
        }
    }
    [object] isBusy_0() {
        if ((-not $this.isAlive)) {
            return $false
        }
        if (($this.taskQueue.size_0() -gt 0)) {
            return $true
        }
        if ($this.runningTask) {
            return $true
        }
        return $false
        return $null
    }
    [void] threadStarted_0() {
    }
    [void] threadStopped_0() {
        if (($this.numThreads -eq 1)) {
            $this.isAlive = $false
            $this.taskQueue.clear_0()
        }
    }
    [void] startTask_1($task) {
    }
    [void] completedTask_1($task) {
    }
    [object] createName_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1($this.poolName).append_1([ThreadPool]::ROOT_NAME).appendint_1(($this.threadID++)).toString_0()
        return $null
    }
}


