# Generated Code Do Not Modify
# package org.allbinary.input

class DirectionalAnalogLocationInputProcessor : AnalogLocationInputProcessor {
    static [string] $jinterfaces = ' GameKeyEventSourceInterface '
    [object] $logUtil = $null
    [object] $inputProcessorArray = $null
    [object] $gameKeyFactory = $null
    [object] $leftGameKeyEvent = $null
    [object] $rightGameKeyEvent = $null
    [object] $upGameKeyEvent = $null
    [object] $downGameKeyEvent = $null
    [object] $leftTriggerGameKeyEvent = $null
    [object] $rightTriggerGameKeyEvent = $null

    [void] initFields_DirectionalAnalogLocationInputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameKeyFactory = [GameKeyFactory]::getInstance_0()
        $this.leftGameKeyEvent = [GameKeyEvent]::NONE
        $this.rightGameKeyEvent = [GameKeyEvent]::NONE
        $this.upGameKeyEvent = [GameKeyEvent]::NONE
        $this.downGameKeyEvent = [GameKeyEvent]::NONE
        $this.leftTriggerGameKeyEvent = [GameKeyEvent]::NONE
        $this.rightTriggerGameKeyEvent = [GameKeyEvent]::NONE
    }
    [object] jinit_DirectionalAnalogLocationInputProcessor_1($inputProcessorArray_l) {
        $this.jinit_AnalogLocationInputProcessor_0()
        $this.initFields_DirectionalAnalogLocationInputProcessor()
        $this.inputProcessorArray = $inputProcessorArray_l
        try {
            $this.leftGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.LEFT)
            $this.rightGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.RIGHT)
            $this.upGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.UP)
            $this.downGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.DOWN)
            $this.leftTriggerGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.KEY_NUM0)
            $this.rightTriggerGameKeyEvent = [GameKeyEventFactory]::getInstance_0().getInstanceForInput_2($this, $this.gameKeyFactory.KEY_NUM5)
        } catch {
            $jcaughtN70163 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70163, [Exception])) {
                $e = $jcaughtN70163
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN70163
            }
        }
        return $this
    }
    [void] process_2($allbinaryLayerManager, $analogLocationInput) {
        try {
            $customGPoint = $null
            $customGPoint = $analogLocationInput.getCustomGPoint_0()
            $x = $customGPoint.getX_0()
            $y = $customGPoint.getY_0()
            $leftTrigger = $analogLocationInput.getLeftTrigger_0()
            $rightTrigger = $analogLocationInput.getRightTrigger_0()
            if (($x -lt 0)) {
                $this.inputProcessorArray[$this.leftGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.leftGameKeyEvent, $x)
            } elseif (($x -gt 0)) {
                $this.inputProcessorArray[$this.rightGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.rightGameKeyEvent, $x)
            }
            if (($y -lt 0)) {
                $this.inputProcessorArray[$this.downGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.downGameKeyEvent, $y)
            } elseif (($y -gt 0)) {
                $this.inputProcessorArray[$this.upGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.upGameKeyEvent, $y)
            }
            if (($leftTrigger -gt 0)) {
                $this.inputProcessorArray[$this.leftTriggerGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.leftTriggerGameKeyEvent, $leftTrigger)
            }
            if (($rightTrigger -gt 0)) {
                $this.inputProcessorArray[$this.rightTriggerGameKeyEvent.getKey_0()].processAnalog_3($allbinaryLayerManager, $this.rightTriggerGameKeyEvent, $rightTrigger)
            }
        } catch {
            $jcaughtN70785 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70785, [Exception])) {
                $e = $jcaughtN70785
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4('Unable to process analog input', $this, $commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN70785
            }
        }
    }
    [object] getSourceId_0() {
        return 0
        return $null
    }
}


