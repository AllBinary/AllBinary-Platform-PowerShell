# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class SaveCapturedImageWorker : BasicEventHandler {
    static [string] $jinterfaces = ' CapturedImageWorkerResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $running = $false
    [object] $capturedImageWorkerResultsEventVector = $null

    [void] initFields_SaveCapturedImageWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.capturedImageWorkerResultsEventVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_SaveCapturedImageWorker_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_SaveCapturedImageWorker()
        return $this
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] onCaptureEvent_1($capturedImageEvent) {
        $this.capturedImageWorkerResultsEventVector.add_1($capturedImageEvent)
        $this.run_0()
    }
    [void] onEvent_1($allBinaryEventObject) {
        $this.onCaptureEvent_1($allBinaryEventObject)
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            $timeHelper.setStartTimeTNT_0()
            $capturedImageWorkerResultsEvent = ($this.capturedImageWorkerResultsEventVector.get_1(0))
            $screenBufferedImage = $capturedImageWorkerResultsEvent.getBufferedImage_0()
            [CapturedImageInputOutput]::new().jinit_CapturedImageInputOutput_0().save_2($screenBufferedImage, $capturedImageWorkerResultsEvent.getFrame_0())
            $this.capturedImageWorkerResultsEventVector.remove_1($capturedImageWorkerResultsEvent)
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.setRunning_1($false)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN69812 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69812, [Exception])) {
                $e = $jcaughtN69812
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN69812
            }
        }
    }
}


