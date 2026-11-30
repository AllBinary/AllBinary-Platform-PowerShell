# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameCanvasInputProcessor : InputProcessor {
    [object] $logUtil = $null
    [object] $allBinaryGameCanvas = $null
    [object] $downGameKeyEventHandler = $null
    [object] $upGameKeyEventHandler = $null
    [object] $downKeyEventHandler = $null
    [object] $smallIntegerSingletonFactory = $null
    [object] $inputToGameKeyMapping = $null
    [object] $NONE = $null
    [object] $gameKeyEventFactory = $null

    [void] initFields_GameCanvasInputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.downGameKeyEventHandler = [DownGameKeyEventHandler]::getInstance_0()
        $this.upGameKeyEventHandler = [UpGameKeyEventHandler]::getInstance_0()
        $this.downKeyEventHandler = [DownKeyEventHandler]::getInstance_0()
        $this.smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $this.inputToGameKeyMapping = [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
        $this.NONE = [GameKeyFactory]::getInstance_0().NONE
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
    }
    [object] jinit_GameCanvasInputProcessor_1($allBinaryGameCanvas_l) {
        $this.jinit_InputProcessor_0()
        $this.initFields_GameCanvasInputProcessor()
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
        $this.inputToGameKeyMapping.init_1($this.allBinaryGameCanvas)
        return $this
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($this.allBinaryGameCanvas, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.NONE))) {
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this.allBinaryGameCanvas, $gameKey)
                $this.downGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.ADD_KEY_EVENT)
            }
            $keyCodeAsInteger = $this.smallIntegerSingletonFactory.getAtNoThrow_1($keyCode)
            $this.downKeyEventHandler.fireEventI_1($keyCodeAsInteger)
            $this.downKeyEventHandler.getInstanceForDevice_1($deviceId).fireEventI_1($keyCodeAsInteger)
        } catch {
            $jcaughtN76668 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76668, [Exception])) {
                $e = $jcaughtN76668
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN76668
            }
        }
    }
    [void] keyReleasedByDevice_3($canvas, $keyCode, $deviceId) {
        $this.removeGameKeyEvent_4($canvas, $keyCode, $deviceId, $false)
    }
    [void] removeGameKeyEvent_4($canvas, $keyCode, $deviceId, $repeated) {
        try {
            $gameKey = $this.inputToGameKeyMapping.getInstanceForCanvas_2($canvas, $keyCode)
            if ((-not [JR]::eq($gameKey, $this.NONE))) {
                $gameKeyEventSourceInterface = $canvas
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey)
                $this.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            } else {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameInputStrings.NO_KEY).appendint_1($keyCode).toString_0(), $this, $this.gameInputStrings.REMOVE_KEY_EVENT)
            }
        } catch {
            $jcaughtN77557 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77557, [Exception])) {
                $e = $jcaughtN77557
            $this.logUtil.put_4('Key Event Error', $this, $this.gameInputStrings.REMOVE_KEY_EVENT, $e)
            } else {
                throw $jcaughtN77557
            }
        }
    }
}


