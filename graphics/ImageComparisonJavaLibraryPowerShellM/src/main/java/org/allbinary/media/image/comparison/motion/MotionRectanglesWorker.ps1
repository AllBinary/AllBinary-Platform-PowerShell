# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class MotionRectanglesWorker : BasicEventHandler {
    static [string] $jinterfaces = ' ImageComparisonResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageComparisonInfoVector = $null
    [object] $motionRectangleConstraintsInterface = $null
    [object] $index = 0L
    [object] $running = $false

    [void] initFields_MotionRectanglesWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageComparisonInfoVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_MotionRectanglesWorker_1($motionRectangleConstraintsInterface_l) {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_MotionRectanglesWorker()
        $this.motionRectangleConstraintsInterface = $motionRectangleConstraintsInterface_l
        return $this
    }
    [void] onImageComparisonResultsEvent_1($imageComparisonResultsEvent) {
        $this.imageComparisonInfoVector.add_1($imageComparisonResultsEvent)
        $this.run_0()
    }
    [void] onEvent_1($allBinaryEventObject) {
        $this.onImageComparisonResultsEvent_1($allBinaryEventObject)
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
            $imageComparisonResultsEvent = $this.imageComparisonInfoVector.get_1(0)
            $imageComparisonInfo = $imageComparisonResultsEvent.getImageComparisonResult_0()
            $this.logUtil.putF_3($imageComparisonInfo.toString_0(), $this, $this.commonStrings.RUN)
            $allMotionRectangles = [AllMotionRectangles]::new().jinit_AllMotionRectangles_1($imageComparisonInfo)
            [AllMotionRectanglesResultsCacheSingleton]::getInstance_0().add_1([MotionRectanglesResultsFrameCacheable]::new().jinit_MotionRectanglesResultsFrameCacheable_2($allMotionRectangles, $imageComparisonInfo.getFrameTwo_0()))
            $consolidatedMotionRectangles = [ConsolidateMotionRectangles]::new().jinit_ConsolidateMotionRectangles_1($allMotionRectangles)
            [ConsolidatedMotionRectanglesResultsCacheSingleton]::getInstance_0().add_1([MotionRectanglesResultsFrameCacheable]::new().jinit_MotionRectanglesResultsFrameCacheable_2($consolidatedMotionRectangles, $imageComparisonInfo.getFrameTwo_0()))
            $constrainedMotionRectangles = [ConstrainedMotionRectangles]::new().jinit_ConstrainedMotionRectangles_2($this.motionRectangleConstraintsInterface, $consolidatedMotionRectangles)
            $constrainedMotionRectangles.applyMotionRectangleConstraints_1($consolidatedMotionRectangles)
            [ConstrainedMotionRectanglesResultsCacheSingleton]::getInstance_0().add_1([MotionRectanglesResultsFrameCacheable]::new().jinit_MotionRectanglesResultsFrameCacheable_2($constrainedMotionRectangles, $imageComparisonInfo.getFrameTwo_0()))
            $this.fireEvent_1([MotionRectanglesResultsEvent]::new().jinit_MotionRectanglesResultsEvent_3($this, $imageComparisonInfo.getFrameTwo_0(), $constrainedMotionRectangles))
            $this.imageComparisonInfoVector.remove_1($imageComparisonResultsEvent)
            $this.index++
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.setRunning_1($false)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN70570 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70570, [Exception])) {
                $e = $jcaughtN70570
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN70570
            }
        }
    }
}


