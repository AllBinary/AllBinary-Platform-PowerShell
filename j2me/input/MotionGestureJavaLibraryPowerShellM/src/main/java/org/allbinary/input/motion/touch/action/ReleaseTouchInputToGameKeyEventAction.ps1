# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action

class ReleaseTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent {
    [object] $NONE = $null
    static [object] $instance = $null

    static ReleaseTouchInputToGameKeyEventAction() {
        [ReleaseTouchInputToGameKeyEventAction]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_ReleaseTouchInputToGameKeyEventAction() {
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
    }
    static [object] getInstance_0() {
        if (([JR]::eq([ReleaseTouchInputToGameKeyEventAction]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [ReleaseTouchInputToGameKeyEventAction]::instance = [ReleaseTouchInputToGameKeyEventAction]::new().jinit_ReleaseTouchInputToGameKeyEventAction_0()
        }
        return [ReleaseTouchInputToGameKeyEventAction]::instance
        return $null
    }
    [object] jinit_ReleaseTouchInputToGameKeyEventAction_0() {
        $this.jinit_GameKeyCompleteMotionGestureInputEvent_3('Release Action', [TouchMotionGestureFactory]::getInstance_0().RELEASED, [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
        $this.initFields_ReleaseTouchInputToGameKeyEventAction()
        try {
            $this.setGameKey_1($this.NONE)
            $this.setGameKeyEvent_1([GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.NONE))
        } catch {
            $jcaughtN67708 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67708, [Exception])) {
                $e = $jcaughtN67708
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN67708
            }
        }
        return $this
    }
    [void] update_0() {
    }
}


