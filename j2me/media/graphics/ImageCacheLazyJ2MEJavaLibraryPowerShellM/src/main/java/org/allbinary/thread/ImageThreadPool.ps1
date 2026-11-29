# Generated Code Do Not Modify
# package org.allbinary.thread

class ImageThreadPool : ThreadPool {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ImageThreadPool() {
        [ImageThreadPool]::instance = [ImageThreadPool]::new().jinit_ImageThreadPool_3('ImageLoader', 1, [ThreadPool]::NORMAL_PRIORITY)
    }

    [void] initFields_ImageThreadPool() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [ImageThreadPool]::instance
        return $null
    }
    [object] jinit_ImageThreadPool_3($poolName_l, $numThreads_l, $priority_l) {
        $this.jinit_ThreadPool_3($poolName_l, $numThreads_l, $priority_l)
        $this.initFields_ImageThreadPool()
        return $this
    }
    [void] runTask_1($task) {
        ([ThreadPool]$this).runTask_1($task)
    }
    [void] startTask_1($task) {
    }
    [void] completedTask_1($task) {
    }
}


