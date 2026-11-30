# Generated Code Do Not Modify
# package org.allbinary.canvas

class RunnableCanvas : MyCanvas {
    static [string] $jinterfaces = ' RunnableInterface '
    [object] $nullUtil = $null
    [object] $stdUtil = $null
    [object] $systemWrapper = $null
    [object] $tsUtil = $null
    [object] $thread_0 = $null
    [object] $currentThread = $null
    [object] $running = $false
    [object] $loopTimeHelper = $null
    [object] $runnableCanvasRefreshHelper = $null
    [object] $commonLabels = $null
    [object] $threadObjectUtil = $null
    [object] $SET_RUNNING = $null
    [object] $IS_RUNNING = $null
    [object] $THREAD_6 = $null
    [object] $NOT_EQUAL = $null
    [object] $PAUSE_SLEEP = $null
    [object] $START_PAUSE = $null
    [object] $END_PAUSE = $null
    [object] $PROCESS_LOOP_SLEEP = $null
    [object] $pauseWait = 0L
    [object] $notified = $false

    [void] initFields_RunnableCanvas() {
        $this.nullUtil = [NullUtil]::getInstance_0()
        $this.stdUtil = [StdUtil]::getInstance_0()
        $this.systemWrapper = [ABSystemWrapper]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.thread_0 = [NullThread]::NULL_THREAD
        $this.currentThread = [NullThread]::NULL_THREAD
        $this.loopTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1([NullWaitGameRunnable]::getInstance_0().WAIT)
        $this.runnableCanvasRefreshHelper = [Processor]::getInstance_0()
        $this.commonLabels = [CommonLabels]::getInstance_0()
        $this.threadObjectUtil = [ThreadObjectUtil]::getInstance_0()
        $this.SET_RUNNING = 'setRunning'
        $this.IS_RUNNING = 'isRunning'
        $this.THREAD_6 = 'Thread: '
        $this.NOT_EQUAL = ' != '
        $this.PAUSE_SLEEP = 'pause sleep'
        $this.START_PAUSE = 'start pause - game thread sleep at: '
        $this.END_PAUSE = 'end pause - game thread sleep at: '
        $this.PROCESS_LOOP_SLEEP = 'processLoopSleep'
        $this.pauseWait = 0L
        $this.notified = $false
    }
    [object] jinit_RunnableCanvas_3($commandListener_l, $childNameList_l, $hasParam) {
        $this.jinit_MyCanvas_2([CommonStrings]::getInstance_0().UNKNOWN, $childNameList_l)
        $this.initFields_RunnableCanvas()
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('RunnableCanvas delay: ').appendint_1($this.loopTimeHelper.delay).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
        $this.runnableCanvasRefreshHelper = [RunnableCanvasRefreshHelper]::new().jinit_RunnableCanvasRefreshHelper_1($this)
        if ((-not [JR]::isNull($commandListener_l))) {
            $this.initCommands_1($commandListener_l)
        } elseif ($hasParam) {
            $this.logUtil.putF_3('commandListener was null', $this, 'initCommands')
        }
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.logUtil.putF_3($this.commonStrings.NOT_IMPLEMENTED, $this, 'initCommands')
    }
    [object] isMainCanvas_0() {
        if ((-not [JR]::isNull($this.getCustomCommandListener_0()))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [void] setThread_1($thread_l) {
        $this.thread_0 = $thread_l
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
        if ((-not $this.running)) {
            $this.thread_0 = [NullThread]::NULL_THREAD
            if ($true) {
                $this.threadObjectUtil.notifyObject_1($this)
            }
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.IS_RUNNING).appendboolean_1($this.running).toString_0(), $this, $this.SET_RUNNING)
    }
    [object] isRunning_0() {
        if (([JR]::eq($this.thread_0, $this.currentThread))) {
            return $this.running
        } else {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.THREAD_6)
            if ((-not [JR]::isNull($this.thread_0))) {
                $stringBuffer.append_1($this.thread_0.toString_0())
            }
            $stringBuffer.append_1($this.NOT_EQUAL)
            if ((-not [JR]::isNull($this.currentThread))) {
                $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.currentThread))
            }
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.IS_RUNNING)
            return $false
        }
        return $null
    }
    [object] getLoopTimeHelperP_0() {
        return $this.loopTimeHelper
        return $null
    }
    [void] setWait_1($wait) {
        $this.loopTimeHelper.delay = $wait
        $this.pauseWait = [JR]::lmul([long]($wait), 3L)
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('setWait - delay: ').appendint_1($this.loopTimeHelper.delay).toString_0(), $this, $this.commonStrings.CONSTRUCTOR)
    }
    [object] getWait_0() {
        return $this.loopTimeHelper.delay
        return $null
    }
    [void] setCurrentThread_0() {
        $this.currentThread = [Thread]::currentThread_0()
    }
    [void] setCurrentThreadFake_0() {
        $this.currentThread = $this.thread_0
    }
    [void] showNotify_0() {
        try {
            $this.stopWaiting_0()
        } catch {
            $jcaughtN72280 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72280, [Exception])) {
                $e = $jcaughtN72280
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'showNotify', $e)
            } else {
                throw $jcaughtN72280
            }
        }
    }
    [void] stopWaiting_0() {
        $this.notified = $true
        if ($true) {
            $this.threadObjectUtil.notifyObject_1($this)
        }
        $this.repaint_0()
    }
    [void] waitOnNotify_1($wait) {
        if ((-not $this.notified)) {
            if (($wait -gt 0L)) {
                $this.threadObjectUtil.waitObjectFor_2($this, $wait)
            } else {
                $this.threadObjectUtil.waitObject_1($this)
            }
        }
    }
    [void] processSleep_0() {
        [Thread]::sleep_1($this.pauseWait)
    }
    [object] isPausable_0() {
        return $false
        return $null
    }
    [void] processGameSleep_1($sleep) {
        [Thread]::sleep_1($sleep)
    }
    [void] processLoopSleep_0() {
        $this.runnableCanvasRefreshHelper.process_0()
        if ($this.isPaused_0()) {
            $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
            if (($this.isRunning_0() -and (-not $this.isSingleThread_0()))) {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $currentTimeMillis = $this.systemWrapper.currentTimeMillis_0()
                $this.logUtil.putF_3($stringMaker.append_1($this.START_PAUSE).appendlong_1($currentTimeMillis).append_1($this.PAUSE_SLEEP).appendlong_1($this.pauseWait).toString_0(), $this, $this.PROCESS_LOOP_SLEEP)
                while ((($this.isPaused_0() -and $this.isRunning_0()) -and (-not $this.isSingleThread_0()))) {
                    $this.processSleep_0()
                    if ((-not $this.isPausable_0())) {
                        $stringMaker.delete_2(0, $stringMaker.length_0())
                        $this.logUtil.putF_3($stringMaker.append_1($this.END_PAUSE).appendlong_1($currentTimeMillis).toString_0(), $this, $this.PROCESS_LOOP_SLEEP)
                        return
                    }
                }
            }
        }
        $elapsedTime = $this.loopTimeHelper.getElapsedTNT_0()
        $wait = [long]($this.loopTimeHelper.delay)
        if (($elapsedTime -gt $wait)) {
            $elapsedTime = $wait
        } else {
            $this.processGameSleep_1([JR]::i64($wait - $elapsedTime))
        }
    }
    [object] isSingleThread_0() {
        return $false
        return $null
    }
    [void] run_0() {
        $this.setCurrentThread_0()
    }
    [void] end2_0() {
    }
    [object] getType_0() {
        return [JR]::i32(-1)
        return $null
    }
}


