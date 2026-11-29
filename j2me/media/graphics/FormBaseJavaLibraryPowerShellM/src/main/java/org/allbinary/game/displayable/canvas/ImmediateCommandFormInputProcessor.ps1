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
            $jcaughtN80465 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80465, [Exception])) {
                $e = $jcaughtN80465
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_PRESS_GAME_KEY, $e)
            } else {
                throw $jcaughtN80465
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
            $jcaughtN80762 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80762, [Exception])) {
                $e = $jcaughtN80762
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_DOWN_GAME_KEY, $e)
            } else {
                throw $jcaughtN80762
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
            $jcaughtN81059 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81059, [Exception])) {
                $e = $jcaughtN81059
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.gameInputStrings.ON_UP_GAME_KEY, $e)
            } else {
                throw $jcaughtN81059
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
            $jcaughtN81356 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81356, [Exception])) {
                $e = $jcaughtN81356
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onMotionGestureEvent', $e)
            } else {
                throw $jcaughtN81356
            }
        }
    }
}


