# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class SaveMotionRectanglesResultsWorker : JObject {
    static [string] $jinterfaces = ' MotionRectanglesResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $running = $false
    [object] $motionRectanglesVector = $null

    [void] initFields_SaveMotionRectanglesResultsWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_SaveMotionRectanglesResultsWorker_0() {
        $this.jinit_JObject_0()
        $this.initFields_SaveMotionRectanglesResultsWorker()
        $this.motionRectanglesVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] getMotionRectanglesVector_0() {
        return $this.motionRectanglesVector
        return $null
    }
    [void] onMotionRectanglesImageComparisonResultsEvent_1($motionRectanglesResultsEvent) {
        $this.getMotionRectanglesVector_0().add_1($motionRectanglesResultsEvent)
        $this.run_0()
    }
    [void] onEvent_1($allBinaryEventObject) {
        $this.onMotionRectanglesImageComparisonResultsEvent_1($allBinaryEventObject)
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            $timeHelper.setStartTimeTNT_0()
            $motionRectanglesResultsEvent = $this.getMotionRectanglesVector_0().get_1(0)
            $motionRectangles = $motionRectanglesResultsEvent.getMotionRectangles_0()
            [MotionRectanglesImageInputOutput]::new().jinit_MotionRectanglesImageInputOutput_0().save_2($motionRectangles, $motionRectanglesResultsEvent.getFrame_0())
            $this.getMotionRectanglesVector_0().remove_1($motionRectangles)
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN69830 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69830, [Exception])) {
                $e = $jcaughtN69830
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN69830
            }
        }
    }
}


