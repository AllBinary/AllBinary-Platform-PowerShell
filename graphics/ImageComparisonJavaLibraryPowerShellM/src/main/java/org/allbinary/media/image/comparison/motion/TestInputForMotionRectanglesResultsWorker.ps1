# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion

class TestInputForMotionRectanglesResultsWorker : JObject {
    static [string] $jinterfaces = ' MotionRectanglesResultsListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $index = 0L
    [object] $running = $false
    [object] $motionRectanglesVector = $null

    [void] initFields_TestInputForMotionRectanglesResultsWorker() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TestInputForMotionRectanglesResultsWorker_0() {
        $this.jinit_JObject_0()
        $this.initFields_TestInputForMotionRectanglesResultsWorker()
        $this.motionRectanglesVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] getMotionRectanglesVector_0() {
        return $this.motionRectanglesVector
        return $null
    }
    [void] onMotionRectanglesImageComparisonResultsEvent_1($motionRectanglesImageComparisonResultsEvent) {
        $this.getMotionRectanglesVector_0().add_1($motionRectanglesImageComparisonResultsEvent.getMotionRectangles_0())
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
            $motionRectangles = $this.getMotionRectanglesVector_0().get_1(0)
            $motionRectangleVector = $motionRectangles.getVector_0()
            if (($motionRectangleVector.size_0() -gt 0)) {
                $rectangle = $motionRectangleVector.get_1(0)
                $robotHashtable = [InputRobotFactory]::getInstance_0().get_0()
                $inputTypeNameArray = $robotHashtable.keySet_0().toArray_0()
                $size = $inputTypeNameArray.Length
                $index_l = 0
                for (; ($index_l -lt $size); $index_l++) {
                    $inputTypeNameString = $inputTypeNameArray[$index_l]
                    $inputRobotInterface = $robotHashtable.get_1($inputTypeNameString)
                    $inputRobotInterface.mouseMoveToTarget_1($rectangle)
                    if (($inputRobotInterface.getName_0().compareTo_1([TempInputRobotNames]::DX_NAME) -eq 0)) {
                        $inputRobotInterface.mousePress_1([InputEvent]::BUTTON1_MASK)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.mouseRelease_1([InputEvent]::BUTTON1_MASK)
                        $inputRobotInterface.mousePress_1([InputEvent]::BUTTON2_MASK)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.mouseRelease_1([InputEvent]::BUTTON2_MASK)
                        $inputRobotInterface.mousePress_1([InputEvent]::BUTTON3_MASK)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.mouseRelease_1([InputEvent]::BUTTON3_MASK)
                        $inputRobotInterface.keyPress_1([KeyEvent]::VK_1)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.keyRelease_1([KeyEvent]::VK_1)
                        $inputRobotInterface.keyPress_1([KeyEvent]::VK_2)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.keyRelease_1([KeyEvent]::VK_2)
                        $inputRobotInterface.keyPress_1([KeyEvent]::VK_3)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.keyRelease_1([KeyEvent]::VK_3)
                        $inputRobotInterface.keyPress_1([KeyEvent]::VK_4)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.keyRelease_1([KeyEvent]::VK_4)
                        $inputRobotInterface.keyPress_1([KeyEvent]::VK_F1)
                        [Thread]::sleep_1(300)
                        $inputRobotInterface.keyRelease_1([KeyEvent]::VK_F1)
                    }
                }
            }
            $this.index++
            $this.getMotionRectanglesVector_0().remove_1($motionRectangles)
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().ELAPSED + [JR]::str($timeHelper.getElapsedTNT_0())), $this, $this.commonStrings.RUN)
            $this.logUtil.putF_3($this.commonStrings.END, $this, $this.commonStrings.RUN)
        } catch {
            $jcaughtN75940 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75940, [Exception])) {
                $e = $jcaughtN75940
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.RUN, $e)
            } else {
                throw $jcaughtN75940
            }
        }
    }
}


