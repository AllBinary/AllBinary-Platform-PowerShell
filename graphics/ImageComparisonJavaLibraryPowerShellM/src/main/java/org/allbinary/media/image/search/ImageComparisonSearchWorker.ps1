# Generated Code Do Not Modify
# package org.allbinary.media.image.search

class ImageComparisonSearchWorker : BasicEventHandler {
    static [string] $jinterfaces = ' ImageComparisonResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $imageComparisonInfoVector = $null
    [object] $index = 0L
    [object] $running = $false
    [object] $imageSearchConstraintsInterface = $null

    [void] initFields_ImageComparisonSearchWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ImageComparisonSearchWorker_1($imageSearchConstraintsInterface_l) {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ImageComparisonSearchWorker()
        $this.imageComparisonInfoVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.imageSearchConstraintsInterface = $imageSearchConstraintsInterface_l
        return $this
    }
    [void] onImageComparisonResultsEvent_1($imageComparisonResultsEvent) {
        $this.imageComparisonInfoVector.add_1($imageComparisonResultsEvent.getImageComparisonResult_0())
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
            $imageComparisonInfo = $this.imageComparisonInfoVector.get_1(0)
            $this.logUtil.putF_3($imageComparisonInfo.toString_0(), $this, $this.commonStrings.RUN)
            $latestBufferedImage = $imageComparisonInfo.getBufferedImages_0()[1]
            $this.imageComparisonInfoVector.remove_1($imageComparisonInfo)
            $this.index++
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.setRunning_1($false)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN70155 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70155, [Exception])) {
                $e = $jcaughtN70155
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN70155
            }
        }
    }
}


