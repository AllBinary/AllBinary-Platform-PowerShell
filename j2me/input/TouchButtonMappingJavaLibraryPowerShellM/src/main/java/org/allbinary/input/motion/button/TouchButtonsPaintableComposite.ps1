# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonsPaintableComposite : ProcessPaintable {
    static [string] $jinterfaces = ' CompleteMotionGestureInputEventListenerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $inputMappingInterface = $null
    [object] $touchButtonsPaintable = $null
    [object] $timeHelper = $null
    [object] $released = $false
    [object] $METHOD_NAME = $null
    [object] $RELEASE = $null
    [object] $FAST_REPEAT = $null
    [object] $IGNORE = $null

    [void] initFields_TouchButtonsPaintableComposite() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(250)
        $this.released = $true
        $this.METHOD_NAME = 'onCompleteMotionGestureInputEvent'
        $this.RELEASE = 'Ignoring: MotionGestureInput Release'
        $this.FAST_REPEAT = 'Ignoring: MotionGestureInput Repeated To Quickly'
        $this.IGNORE = 'Ignoring: Until Released'
    }
    [object] jinit_TouchButtonsPaintableComposite_2($inputMappingInterface_l, $basicColor) {
        $this.jinit_ProcessPaintable_0()
        $this.initFields_TouchButtonsPaintableComposite()
        $this.inputMappingInterface = $inputMappingInterface_l
        [CompleteMotionGestureInputEventHandler]::getInstance_0().addListenerInterface_1($this)
        $this.touchButtonsPaintable = [TouchButtonsMappingPaintable]::new().jinit_TouchButtonsMappingPaintable_1($basicColor)
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onCompleteMotionGestureInputEvent')
            $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
            $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent
            $gameKey = $gameKeyCompleteMotionGestureInputEvent.getGameKey_0()
            $motionGestureInput = $completeMotionGestureInputEvent.getMotionGestureInput_0()
            if (([JR]::eq($motionGestureInput, $touchMotionGestureFactory.RELEASED))) {
                $this.logUtil.putF_3($this.RELEASE, $this, $this.METHOD_NAME)
                $this.released = $true
                return
            }
            if ((([JR]::eq($motionGestureInput, [TouchMotionGestureFactory]::getInstance_0().NO_MOTION)) -and (-not $this.timeHelper.isTimeTNT_0()))) {
                $this.logUtil.putF_3($this.FAST_REPEAT, $this, $this.METHOD_NAME)
                return
            }
            if ((-not $this.released)) {
                $this.logUtil.putF_3($this.IGNORE, $this, $this.METHOD_NAME)
                return
            }
            $this.released = $false
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('GameKey: ').append_1([StringUtil]::getInstance_0().toString_1($gameKey)).append_1(' MotionGestureInput: ').append_1([StringUtil]::getInstance_0().toString_1($motionGestureInput)).toString_0(), $this, $this.METHOD_NAME)
            $this.inputMappingInterface.processInputMapping_2($gameKey, $motionGestureInput)
        } catch {
            $jcaughtN70173 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70173, [Exception])) {
                $e = $jcaughtN70173
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.METHOD_NAME, $e)
            } else {
                throw $jcaughtN70173
            }
        }
    }
    [void] process_0() {
        [CompleteMotionGestureInputEventHandler]::getInstance_0().removeListener_1($this)
    }
}


