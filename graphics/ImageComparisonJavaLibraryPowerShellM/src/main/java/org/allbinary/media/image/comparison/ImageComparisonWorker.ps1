# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparisonWorker : BasicEventHandler {
    static [string] $jinterfaces = ' CapturedImageWorkerResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $bufferedImageVector = $null
    [object] $imageComparatorConstraintsInterface = $null
    [object] $imageComparator = $null
    [object] $running = $false
    [object] $index2 = 0

    [void] initFields_ImageComparisonWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.bufferedImageVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_ImageComparisonWorker_1($imageComparatorConstraintsInterface_l) {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ImageComparisonWorker()
        $this.imageComparatorConstraintsInterface = $imageComparatorConstraintsInterface_l
        $this.imageComparator = [ImageComparator]::new().jinit_ImageComparator_1($imageComparatorConstraintsInterface_l)
        return $this
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] onCaptureEvent_1($capturedImageWorkerResultsEvent) {
        $this.bufferedImageVector.add_1($capturedImageWorkerResultsEvent)
        if (($this.bufferedImageVector.size_0() -gt 1)) {
            $this.run_0()
        }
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
            if ($this.imageComparatorConstraintsInterface.isFrameAllowed_1($this.index2)) {
                $capturedImageWorkerResultsEvent = [object[]]::new(2)
                $capturedImageWorkerResultsEvent[0] = $this.bufferedImageVector.get_1(0)
                $capturedImageWorkerResultsEvent[1] = $this.bufferedImageVector.get_1(1)
                if (($this.imageComparatorConstraintsInterface.isImageValid_1($capturedImageWorkerResultsEvent[0].getBufferedImage_0()) -and $this.imageComparatorConstraintsInterface.isImageValid_1($capturedImageWorkerResultsEvent[1].getBufferedImage_0()))) {
                    $imageComparisonResult = $this.imageComparator.compare_5($capturedImageWorkerResultsEvent[0].getBufferedImage_0(), $capturedImageWorkerResultsEvent[1].getBufferedImage_0(), $capturedImageWorkerResultsEvent[0].getFrame_0(), $capturedImageWorkerResultsEvent[1].getFrame_0(), 0)
                    $frame = $capturedImageWorkerResultsEvent[1].getFrame_0()
                    $imageComparisonResultFrameCacheable = [ImageComparisonResultFrameCacheable]::new().jinit_ImageComparisonResultFrameCacheable_2($imageComparisonResult, $frame)
                    [ImageComparisonResultCacheSingleton]::getInstance_0().add_1($imageComparisonResultFrameCacheable)
                    $this.fireEvent_1([ImageComparisonResultsEvent]::new().jinit_ImageComparisonResultsEvent_2($this, $imageComparisonResult))
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Image Comparison Result: ').append_1($imageComparisonResult.toString_0()).append_1(' for frame: ').appendlong_1($frame).toString_0(), $this, $this.commonStrings.RUN)
                } else {
                    $this.logUtil.putF_3('An Image Was Not Valid: Image Worker Event Processing terminated', $this, $this.commonStrings.RUN)
                }
            }
            $this.bufferedImageVector.remove_1(0)
            $this.index2++
            $message = [StringMaker]::new().jinit_StringMaker_0().append_1('Frame: ').appendint_1($this.index2).append_1([CommonLabels]::getInstance_0().ELAPSED).appendlong_1($timeHelper.getElapsedTNT_0()).toString_0()
            $this.logUtil.putF_3($message, $this, $this.commonStrings.RUN)
            $this.setRunning_1($false)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN70499 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70499, [Exception])) {
                $e = $jcaughtN70499
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN70499
            }
        }
    }
}


