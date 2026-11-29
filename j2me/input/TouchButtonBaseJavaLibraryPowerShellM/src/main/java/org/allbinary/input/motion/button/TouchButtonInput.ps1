# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonInput : Input {
    static [string] $jinterfaces = ' GameKeyEventSourceInterface '
    [object] $logUtil = $null
    [object] $gameKeyEventFactory = $null
    [object] $TOUCH_BUTTON_SOURCE_ID = 0
    [object] $gameKeyEvent = $null

    [void] initFields_TouchButtonInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.TOUCH_BUTTON_SOURCE_ID = $this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID
        $this.gameKeyEvent = [GameKeyEvent]::NONE
    }
    [object] jinit_TouchButtonInput_2($id_l, $name_l) {
        $this.jinit_Input_2($id_l, $name_l)
        $this.initFields_TouchButtonInput()
        $inputFactory = [InputFactory]::getInstance_0()
        $inputFactory.add_2($this.getId_0(), $this)
        return $this
    }
    [void] update_1($inputToGameKeyMapping) {
        try {
            $gameKey = $inputToGameKeyMapping.getInstance_1($this.getId_0())
            $this.gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this, $gameKey)
        } catch {
            $jcaughtN69206 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69206, [Exception])) {
                $e = $jcaughtN69206
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN69206
            }
        }
    }
    [object] getSourceId_0() {
        return $this.TOUCH_BUTTON_SOURCE_ID
        return $null
    }
    [object] getGameKeyEvent_0() {
        return $this.gameKeyEvent
        return $null
    }
}


