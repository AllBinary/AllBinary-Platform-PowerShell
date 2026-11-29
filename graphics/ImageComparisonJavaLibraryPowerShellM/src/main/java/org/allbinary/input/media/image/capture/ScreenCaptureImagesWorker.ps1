# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class ScreenCaptureImagesWorker : BasicEventHandler {
    static [string] $jinterfaces = ' CaptureWorkerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $running = $false
    [object] $screenScavangerRobot = $null
    static [object] $index = 0L

    [void] initFields_ScreenCaptureImagesWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ScreenCaptureImagesWorker_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ScreenCaptureImagesWorker()
        $this.screenScavangerRobot = [ScreenScavangerRobot]::new().jinit_ScreenScavangerRobot_0()
        [ScreenCaptureImagesWorker]::index = [ProcessingFrameIndexFactory]::next_0()
        return $this
    }
    [object] isRunning_0() {
        return $this.running
        return $null
    }
    [void] setRunning_1($running_l) {
        $this.running = $running_l
    }
    [void] setThread_1($thread) {
    }
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            while ($this.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0()
                $bufferedImage = $this.screenScavangerRobot.getScreenAsBufferedImages_0()[0]
                $frame = [ScreenCaptureImagesWorker]::index
                [ScreenCaptureImagesWorker]::index++
                [CapturedBufferedImagesCacheSingleton]::getInstance_0().add_1([BufferedImageFrameCacheable]::new().jinit_BufferedImageFrameCacheable_2($bufferedImage, $frame))
                $capturedImageEvent = [CapturedImageWorkerResultsEvent]::new().jinit_CapturedImageWorkerResultsEvent_3($this, $frame, $bufferedImage)
                $this.fireEvent_1($capturedImageEvent)
                $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
                $this.setRunning_1($false)
            }
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN70431 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70431, [Exception])) {
                $e = $jcaughtN70431
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN70431
            }
        }
    }
}


