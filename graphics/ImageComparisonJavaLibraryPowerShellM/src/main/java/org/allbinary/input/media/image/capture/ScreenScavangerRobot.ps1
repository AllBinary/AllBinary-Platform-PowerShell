# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class ScreenScavangerRobot : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_ScreenScavangerRobot() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ScreenScavangerRobot_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenScavangerRobot()
        return $this
    }
    [object] getScreenAsBufferedImages_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'getScreenAsBufferedImages')
        $dimScreenSize = [Toolkit]::getDefaultToolkit_0().getScreenSize_0()
        $rectScreenSize = [Rectangle]::new().jinit_Rectangle_1($dimScreenSize)
        $robotHashtable = [InputRobotFactory]::getInstance_0().get_0()
        $bufferedImageArray = [object[]]::new(1)
        $index = 0
        $inputRobotInterface = $robotHashtable.get_1('Java Robot')
        $bufferedImageArray[$index] = $inputRobotInterface.createScreenCapture_1($rectScreenSize)
        $this.logUtil.putF_3('Finish', $this, 'getScreenAsBufferedImages')
        return $bufferedImageArray
        return $null
    }
}


