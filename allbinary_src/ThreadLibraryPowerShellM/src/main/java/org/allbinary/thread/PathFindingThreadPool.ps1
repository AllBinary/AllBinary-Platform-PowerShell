# Generated Code Do Not Modify
# package org.allbinary.thread

class PathFindingThreadPool : ThreadPool {
    static [object] $instance = $null

    static PathFindingThreadPool() {
        [PathFindingThreadPool]::instance = [PathFindingThreadPool]::new().jinit_PathFindingThreadPool_3('PathFinding', 1, 1)
    }

    [void] initFields_PathFindingThreadPool() {
    }
    static [object] getInstance_0() {
        return [PathFindingThreadPool]::instance
        return $null
    }
    [object] jinit_PathFindingThreadPool_3($poolName_l, $numThreads_l, $priority_l) {
        $this.jinit_ThreadPool_3($poolName_l, $numThreads_l, [ThreadPool]::NORMAL_PRIORITY)
        $this.initFields_PathFindingThreadPool()
        return $this
    }
    [void] runTaskWithPriority_1($task) {
        ([ThreadPool]$this).runTaskWithPriority_1($task)
    }
    [void] runTask_1($task) {
        ([ThreadPool]$this).runTask_1($task)
    }
    [void] startTask_1($task) {
    }
    [void] completedTask_1($task) {
    }
}


