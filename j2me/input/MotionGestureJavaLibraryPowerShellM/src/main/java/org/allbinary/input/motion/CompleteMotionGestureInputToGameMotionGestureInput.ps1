# Generated Code Do Not Modify
# package org.allbinary.input.motion

class CompleteMotionGestureInputToGameMotionGestureInput : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static CompleteMotionGestureInputToGameMotionGestureInput() {
        [CompleteMotionGestureInputToGameMotionGestureInput]::instance = [CompleteMotionGestureInputToGameMotionGestureInput]::new().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0()
    }

    [void] initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        $this.jinit_JObject_0()
        $this.initFields_CompleteMotionGestureInputToGameMotionGestureInput()
        return $this
    }
    static [object] getInstance_0() {
        return [CompleteMotionGestureInputToGameMotionGestureInput]::instance
        return $null
    }
    [void] init_0() {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            [PreLogUtil]::put_3('Compound Motion Gestures', $this, $commonStrings.INIT)
            $motionGestureConfiguration = [MotionGestureConfigurationFactory]::getInstance_0()
            $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.DIAGONAL_DOWN_LEFT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [DiagonalDownLeftTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [DiagonalDownRightTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.DIAGONAL_UP_LEFT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [DiagonalUpLeftTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.DIAGONAL_UP_RIGHT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [DiagonalUpRightTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.LEFT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [LeftTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.RIGHT)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [RightTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.DOWN)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [DownTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.UP)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [UpTouchInputToGameKeyEventAction]::getInstance_0())
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.add_1($touchMotionGestureFactory.RELEASED)
            $motionGestureConfiguration.addMotionGestureAction_2($list, [ReleaseTouchInputToGameKeyEventAction]::getInstance_0())
        } catch {
            $jcaughtN68497 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68497, [Exception])) {
                $e = $jcaughtN68497
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN68497
            }
        }
    }
}


