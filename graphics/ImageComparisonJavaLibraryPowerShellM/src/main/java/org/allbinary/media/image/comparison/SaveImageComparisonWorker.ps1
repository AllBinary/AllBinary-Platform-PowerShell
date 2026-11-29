# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class SaveImageComparisonWorker : JObject {
    static [string] $jinterfaces = ' ImageComparisonResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $running = $false
    [object] $imageComparisonInfoVector = $null

    [void] initFields_SaveImageComparisonWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.imageComparisonInfoVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_SaveImageComparisonWorker_0() {
        $this.jinit_JObject_0()
        $this.initFields_SaveImageComparisonWorker()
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
            [ComparisonImageInputOutput]::new().jinit_ComparisonImageInputOutput_0().save_2($imageComparisonInfo, $imageComparisonInfo.getFrameTwo_0())
            $this.imageComparisonInfoVector.remove_1($imageComparisonInfo)
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN69703 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69703, [Exception])) {
                $e = $jcaughtN69703
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN69703
            }
        }
    }
}


