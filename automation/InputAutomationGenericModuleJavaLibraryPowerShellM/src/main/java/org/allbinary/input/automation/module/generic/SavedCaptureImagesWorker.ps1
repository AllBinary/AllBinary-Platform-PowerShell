# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic

class SavedCaptureImagesWorker : BasicEventHandler {
    static [string] $jinterfaces = ' CaptureWorkerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $running = $false
    [object] $screenScavangerRobot = $null
    [object] $savedCaptureGenericProfileDataWorkerType = $null
    static [object] $index = 0L

    [void] initFields_SavedCaptureImagesWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_SavedCaptureImagesWorker_1($savedCaptureGenericProfileDataWorkerType_l) {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_SavedCaptureImagesWorker()
        $this.savedCaptureGenericProfileDataWorkerType = $savedCaptureGenericProfileDataWorkerType_l
        $this.screenScavangerRobot = [ScreenScavangerRobot]::new().jinit_ScreenScavangerRobot_0()
        [SavedCaptureImagesWorker]::index = [ProcessingFrameIndexFactory]::next_0()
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
    [void] run_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.RUN)
            $this.setRunning_1($true)
            $timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1000)
            while ($this.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0()
                $frame = [SavedCaptureImagesWorker]::index
                $filePathStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $filePathStringBuffer.append_1($this.savedCaptureGenericProfileDataWorkerType.getPath_0())
                $filePathStringBuffer.append_1([LongUtil]::fillIn_1($frame.toString_0()))
                $filePathStringBuffer.append_1([MediaDataFactory]::getInstance_0().JPG.getExtension_0())
                $filePath = $filePathStringBuffer.toString_0()
                $this.logUtil.putF_3(('Loading Image File Path: ' + $filePath), $this, $this.commonStrings.RUN)
                $file = [File]::new().jinit_File_1($filePath)
                if ($file.isFile_0()) {
                    $bufferedImage = [ImageIO]::read_1($file)
                    [SavedCaptureImagesWorker]::index++
                    [CapturedBufferedImagesCacheSingleton]::getInstance_0().add_1([BufferedImageFrameCacheable]::new().jinit_BufferedImageFrameCacheable_2($bufferedImage, $frame))
                    $capturedImageEvent = [CapturedImageWorkerResultsEvent]::new().jinit_CapturedImageWorkerResultsEvent_3($this, $frame, $bufferedImage)
                    $this.fireEvent_1($capturedImageEvent)
                } else {
                    $this.logUtil.putF_3(('Could Not Load File: ' + $filePath), $this, $this.commonStrings.RUN)
                }
                $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
                $this.setRunning_1($false)
            }
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN71965 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71965, [Exception])) {
                $e = $jcaughtN71965
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN71965
            }
        }
    }
}


