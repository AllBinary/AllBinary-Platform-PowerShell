# Generated Code Do Not Modify
# package org.allbinary.input.automation.module

class TestInputAutomationWorker : JObject {
    [object] $captureWorker = $null
    [object] $imageComparisonWorker = $null
    [object] $motionRectanglesWorker = $null
    [object] $changedPixelsImageComparisonResultsWorker = $null
    [object] $saveMotionRectanglesAsImagesWorker = $null
    [object] $moveMouseToFirstMotionRectanglesResultsWorker = $null

    [void] initFields_TestInputAutomationWorker() {
    }
    [object] jinit_TestInputAutomationWorker_0() {
        $this.jinit_JObject_0()
        $this.initFields_TestInputAutomationWorker()
        $this.captureWorker = [ScreenCaptureImagesWorker]::new().jinit_ScreenCaptureImagesWorker_0()
        $this.changedPixelsImageComparisonResultsWorker = [SaveImageComparisonWorker]::new().jinit_SaveImageComparisonWorker_0()
        $this.saveMotionRectanglesAsImagesWorker = [SaveMotionRectanglesResultsWorker]::new().jinit_SaveMotionRectanglesResultsWorker_0()
        $this.moveMouseToFirstMotionRectanglesResultsWorker = [TestInputForMotionRectanglesResultsWorker]::new().jinit_TestInputForMotionRectanglesResultsWorker_0()
        $this.motionRectanglesWorker.addListenerInterface_1($this.saveMotionRectanglesAsImagesWorker)
        $this.motionRectanglesWorker.addListenerInterface_1($this.moveMouseToFirstMotionRectanglesResultsWorker)
        $this.imageComparisonWorker.addListenerInterface_1($this.changedPixelsImageComparisonResultsWorker)
        $this.imageComparisonWorker.addListenerInterface_1($this.motionRectanglesWorker)
        $this.captureWorker.addListenerInterface_1($this.imageComparisonWorker)
        return $this
    }
}


