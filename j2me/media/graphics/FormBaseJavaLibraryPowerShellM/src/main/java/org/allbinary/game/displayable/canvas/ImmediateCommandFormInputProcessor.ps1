# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class ImmediateCommandFormInputProcessor : CommandFormInputProcessor {
    [object] $timeHelper = $null
    [object] $gameCommandCanvas = $null

    [void] initFields_ImmediateCommandFormInputProcessor() {
        $this.timeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(25)
    }
    [object] jinit_ImmediateCommandFormInputProcessor_4($gameKeyEventList_l, $playerInputId_l, $gameCommandCanvas_l, $form_l) {
        $this.jinit_CommandFormInputProcessor_4($gameKeyEventList_l, $playerInputId_l, $gameCommandCanvas_l, $form_l)
        $this.initFields_ImmediateCommandFormInputProcessor()
        $this.gameCommandCanvas = $gameCommandCanvas_l
        return $this
    }
    [void] onPressGameKeyEvent_1($gameKeyEvent) {
        try {
            ([CommandFormInputProcessor]$this).onPressGameKeyEvent_1($gameKeyEvent)
            if ($this.timeHelper.isTimeTNT_0()) {
                $this.processInputList_0()
                $this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1($this.getCanvas_0())
            }
        } catch {
            $jcaughtN71705 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71705, [Exception])) {
                $e = $jcaughtN71705
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_PRESS_GAME_KEY, $e)
            } else {
                throw $jcaughtN71705
            }
        }
    }
    [void] onDownGameKeyEvent_1($gameKeyEvent) {
        try {
            ([CommandFormInputProcessor]$this).onDownGameKeyEvent_1($gameKeyEvent)
            if ($this.timeHelper.isTimeTNT_0()) {
                $this.processInputList_0()
                $this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1($this.getCanvas_0())
            }
        } catch {
            $jcaughtN72002 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72002, [Exception])) {
                $e = $jcaughtN72002
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_DOWN_GAME_KEY, $e)
            } else {
                throw $jcaughtN72002
            }
        }
    }
    [void] onUpGameKeyEvent_1($gameKeyEvent) {
        try {
            ([CommandFormInputProcessor]$this).onUpGameKeyEvent_1($gameKeyEvent)
            if ($this.timeHelper.isTimeTNT_0()) {
                $this.processInputList_0()
                $this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1($this.getCanvas_0())
            }
        } catch {
            $jcaughtN72299 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72299, [Exception])) {
                $e = $jcaughtN72299
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_UP_GAME_KEY, $e)
            } else {
                throw $jcaughtN72299
            }
        }
    }
    [void] onMotionGestureEvent_1($motionGestureEvent) {
        try {
            ([CommandFormInputProcessor]$this).onMotionGestureEvent_1($motionGestureEvent)
            if ($this.timeHelper.isTimeTNT_0()) {
                $this.processInputList_0()
                $this.gameCommandCanvas.repaintBehavior.onChangeRepaint_1($this.getCanvas_0())
            }
        } catch {
            $jcaughtN72596 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72596, [Exception])) {
                $e = $jcaughtN72596
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onMotionGestureEvent', $e)
            } else {
                throw $jcaughtN72596
            }
        }
    }
}


