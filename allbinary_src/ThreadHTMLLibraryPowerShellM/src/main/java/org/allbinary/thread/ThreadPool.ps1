# Generated Code Do Not Modify
# package org.allbinary.thread

class ThreadPool : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $NULL_RUNNABLE = $null
    [object] $threadPoolStrings = $null
    [object] $threadObjectUtil = $null
    [object] $isAlive = $false
    [object] $taskQueue = $null
    [object] $numThreads = 0
    [object] $runningTask = $false
    [object] $currentPriorityRunnable = $null
    static [object] $NORMAL_PRIORITY = 5

    [void] initFields_ThreadPool() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.NULL_RUNNABLE = [NullRunnable]::getInstance_0()
        $this.threadPoolStrings = [ThreadPoolStrings]::getInstance_0()
        $this.threadObjectUtil = [ThreadObjectUtil]::getInstance_0()
        $this.taskQueue = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.currentPriorityRunnable = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    }
    [object] jinit_ThreadPool_3($poolName, $numThreads_l, $priority) {
        $this.jinit_JObject_0()
        $this.initFields_ThreadPool()
        return $this
    }
    [void] runAPriorityTask_0() {
        if ((-not $this.currentPriorityRunnable.isDone_0())) {
            $this.currentPriorityRunnable.run_0()
        } else {
            $runnable = $this.getTask_0()
            if (([JR]::eq($runnable, $this.NULL_RUNNABLE))) {
                return
            }
            $this.currentPriorityRunnable = $runnable
            if ((-not (([JR]::eq($this.currentPriorityRunnable, $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE))))) {
                $this.currentPriorityRunnable.reset_0()
                $this.currentPriorityRunnable.run_0()
            }
        }
    }
    [void] runATask_0() {
        $runnable = $this.getTask_0()
        if ((-not [JR]::isNull($runnable))) {
            $runnable.run_0()
        }
    }
    [void] init_0() {
        if ((-not $this.isAlive)) {
            $this.isAlive = $true
            $this.taskQueue = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        }
    }
    [void] runTaskWithPriority_1($task) {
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
        }
    }
    [void] runTask_1($task) {
        if ((-not $this.isAlive)) {
            $this.init_0()
        }
        if ((-not [JR]::isNull($task))) {
            $this.taskQueue.add_1($task)
        }
    }
    [object] getTask_0() {
        if ($this.taskQueue.isEmpty_0()) {
            return $this.NULL_RUNNABLE
        }
        return $this.taskQueue.removeAt_1(0)
        return $null
    }
    [void] clear_0() {
        $this.taskQueue.clear_0()
    }
    [void] close_0() {
        if ($this.isAlive) {
            $this.isAlive = $false
            $this.taskQueue.clear_0()
            $this.currentPriorityRunnable = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
        }
    }
    [void] join_0() {
        $this.isAlive = $false
        $this.taskQueue.clear_0()
        $this.currentPriorityRunnable = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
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
            $this.currentPriorityRunnable = $this.threadObjectUtil.NULL_PRIORITY_RUNNABLE
        }
    }
    [void] startTask_1($task) {
    }
    [void] completedTask_1($task) {
    }
}


