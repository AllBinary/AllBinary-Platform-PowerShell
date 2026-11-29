# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class FormInputProcessor : InputProcessor {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $gameKeyEventFactory = $null
    [object] $downKeyEventHandler = $null
    [object] $upGameKeyEventHandler = $null
    [object] $inputFactory = $null
    [object] $platformKeyFactory = $null
    [object] $allBinaryGameCanvas = $null

    [void] initFields_FormInputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        $this.downKeyEventHandler = [DownKeyEventHandler]::getInstance_0()
        $this.upGameKeyEventHandler = [UpGameKeyEventHandler]::getInstance_0()
        $this.inputFactory = [InputFactory]::getInstance_0()
        $this.platformKeyFactory = [PlatformKeyFactory]::getInstance_0()
    }
    [object] jinit_FormInputProcessor_1($allBinaryGameCanvas_l) {
        $this.jinit_InputProcessor_0()
        $this.initFields_FormInputProcessor()
        $this.allBinaryGameCanvas = $allBinaryGameCanvas_l
        return $this
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
        try {
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.inputFactory.KEY_CODE_LABEL).appendint_1($keyCode).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.inputFactory.DEVICE_ID_LABEL).appendint_1($deviceId).toString_0(), $this, $this.gameInputStrings.KEY_PRESSED)
            $input_ = $this.inputFactory.getInstanceById_1($keyCode)
            $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($this.allBinaryGameCanvas, $input_)
            $this.downKeyEventHandler.fireEventForGameKeyEvent_1($gameKeyEvent)
        } catch {
            $jcaughtN83891 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN83891, [Exception])) {
                $e = $jcaughtN83891
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN83891
            }
        }
    }
    [void] keyReleasedByDevice_3($canvas, $keyCode, $deviceId) {
        try {
            $input_ = $this.inputFactory.getInstanceById_1($keyCode)
            if ($this.platformKeyFactory.isEnter_1($input_)) {
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.inputFactory.KEY_CODE_LABEL).appendint_1($keyCode).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.inputFactory.DEVICE_ID_LABEL).appendint_1($deviceId).toString_0(), $this, $this.gameInputStrings.KEY_RELEASED)
                $gameKey = [GameKeyFactory]::getInstance_0().KEY_NUM0
                $gameKeyEventSourceInterface = $canvas
                $gameKeyEvent = $this.gameKeyEventFactory.getInstanceForInput_2($gameKeyEventSourceInterface, $gameKey)
                $this.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            }
        } catch {
            $jcaughtN84458 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84458, [Exception])) {
                $e = $jcaughtN84458
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ADD_KEY_EVENT, $e)
            } else {
                throw $jcaughtN84458
            }
        }
    }
}


