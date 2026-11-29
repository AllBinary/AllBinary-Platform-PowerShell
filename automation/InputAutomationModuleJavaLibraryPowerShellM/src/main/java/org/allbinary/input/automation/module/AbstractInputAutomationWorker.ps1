# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class AbstractInputAutomationWorker : JObject {
    static [string] $jinterfaces = ' RunnableInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $index = 0L
    [object] $running = $false
    [object] $inputAutomationActionInterface = $null
    [object] $captureWorkerInterface = $null
    [object] $imageComparisonWorker = $null
    [object] $motionRectanglesWorker = $null
    [object] $captureThread = $null

    [void] initFields_AbstractInputAutomationWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbstractInputAutomationWorker()
        return $this
    }
    [void] setThread_1($thread) {
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [object] isAnyDataWorkerRunning_0() {
        if (((-not [JR]::isNull($this.captureThread)) -and (((($this.captureThread.isAlive_0() -or $this.getCaptureWorker_0().isRunning_0()) -or $this.getMotionRectanglesWorker_0().isRunning_0()) -or $this.getImageComparisonWorker_0().isRunning_0())))) {
            return $true
        }
        return $false
        return $null
    }
    [void] startDataWorkers_0() {
        if ((-not $this.isAnyDataWorkerRunning_0())) {
            $this.captureThread = [Thread]::new().jinit_Thread_1($this.getCaptureWorker_0())
            $this.logUtil.putF_3(('Starting CaptureWorkers - Need more images - Thread State: ' + $this.captureThread.getState_0().toString_0()), $this, 'startCaptureWorkers')
            $this.captureThread.start_0()
        }
    }
    [void] waitForDataWorkers_0() {
        while ($this.isAnyDataWorkerRunning_0()) {
            $this.logUtil.putF_3('Waiting', $this, $this.commonStrings.RUN)
            [Thread]::sleep_1(250)
        }
    }
    [void] stopDataWorkers_0() {
        $this.getCaptureWorker_0().setRunning_1($false)
    }
    [void] process_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            while ($this.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0()
                $this.process_0()
                $this.index++
                $this.logUtil.putF_3(((([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())) + ' Index: ') + [JR]::str($this.index)), $this, $this.commonStrings.RUN)
            }
            $this.stopDataWorkers_0()
            $this.waitForDataWorkers_0()
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN71208 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71208, [Exception])) {
                $e = $jcaughtN71208
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN71208
            }
        }
    }
    [object] getInputAutomationActionInterface_0() {
        return $this.inputAutomationActionInterface
        return $null
    }
    [void] setInputAutomationActionInterface_1($inputAutomationActionInterface_l) {
        $this.inputAutomationActionInterface = $inputAutomationActionInterface_l
    }
    [object] getCaptureWorker_0() {
        return $this.captureWorkerInterface
        return $null
    }
    [void] setCaptureWorker_1($captureWorkerInterface_l) {
        $this.captureWorkerInterface = $captureWorkerInterface_l
    }
    [object] getImageComparisonWorker_0() {
        return $this.imageComparisonWorker
        return $null
    }
    [void] setImageComparisonWorker_1($imageComparisonWorker_l) {
        $this.imageComparisonWorker = $imageComparisonWorker_l
    }
    [object] getMotionRectanglesWorker_0() {
        return $this.motionRectanglesWorker
        return $null
    }
    [void] setMotionRectanglesWorker_1($motionRectanglesWorker_l) {
        $this.motionRectanglesWorker = $motionRectanglesWorker_l
    }
}


