# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PopupMenuInputProcessor : BasicMenuInputProcessor {
    [object] $rectangleCollisionUtil = $null
    [object] $CLICK_DELAY = 0
    [object] $clickTimeHelper = $null
    [object] $rectangle = $null

    [void] initFields_PopupMenuInputProcessor() {
        $this.rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $this.CLICK_DELAY = 120
        $this.clickTimeHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1($this.CLICK_DELAY)
    }
    [object] jinit_PopupMenuInputProcessor_4($gameKeyEventList_l, $playerInputId_l, $gameCanvas, $rectangle_l) {
        $this.jinit_BasicMenuInputProcessor_3($gameKeyEventList_l, $playerInputId_l, $gameCanvas)
        $this.initFields_PopupMenuInputProcessor()
        $this.rectangle = $rectangle_l
        return $this
    }
    [void] init_1($rectangle_l) {
        $this.rectangle = $rectangle_l
    }
    [object] processInput_1($key) {
        if (($key -eq [Canvas]::KEY_STAR)) {
            $gameCanvas = $this.getCanvas_0()
            $gameCanvas.toggleMenu_0()
            return 1
        }
        return 0
        return $null
    }
    [object] processInputList_0() {
        try {
            $motionInputsIndex = $this.processMotionInputs_0()
            $list = $this.getGameKeyEventList_0()
            $size = $list.size_0()
            $key = 0
            $gameKeyEvent = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameKeyEvent = $list.objectArray[$index]
                if ((-not [JR]::isNull($gameKeyEvent))) {
                    $key = $gameKeyEvent.getKey_0()
                    if (($this.processInput_1($key) -eq 1)) {
                        break
                    }
                }
            }
            $this.clear_0()
            if ((($size -gt 0) -or ($motionInputsIndex -ge 0))) {
                return 1
            } else {
                return [JR]::i32(-1)
            }
        } catch {
            $jcaughtN76042 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76042, [Exception])) {
                $e = $jcaughtN76042
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [GameInputStrings]::getInstance_0().PROCESS_INPUT, $e)
            return [JR]::i32(-1)
            } else {
                throw $jcaughtN76042
            }
        }
        return $null
    }
    [object] processMotionInputs_0() {
        $lastIndex = [JR]::i32($this.motionGestureEventList.size_0() - 1)
        if (($lastIndex -ge 0)) {
            $motionGestureEvent = $this.motionGestureEventList.objectArray[$lastIndex]
            $this.processMotionInput_1($motionGestureEvent)
        }
        $this.motionGestureEventList.clear_0()
        return $lastIndex
        return $null
    }
    [void] processMotionInput_1($motionGestureEvent) {
        if (([JR]::isNull($motionGestureEvent))) {
            $this.logUtil.putF_3('Exception: Bug', $this, $this.gameInputStrings.PROCESS_MOTION_INPUT)
            return
        }
        $touchMotionGestureFactory = [TouchMotionGestureFactory]::getInstance_0()
        $motionGestureInput = $motionGestureEvent.getMotionGesture_0()
        if (([JR]::eq($motionGestureInput, $touchMotionGestureFactory.RELEASED))) {
            $point = $motionGestureEvent.getCurrentPoint_0()
            $rectPoint = $this.rectangle.getPoint_0()
            if ($this.rectangleCollisionUtil.isInside_6($rectPoint.getX_0(), $rectPoint.getY_0(), [JR]::i32($this.rectangle.getMaxX_0() + 20), $this.rectangle.getMaxY_0(), $point.getX_0(), $point.getY_0())) {
                if ($this.clickTimeHelper.isTimeTNT_0()) {
                    $gameCanvas = $this.getCanvas_0()
                    $gameCanvas.toggleMenu_0()
                }
            }
        }
    }
}


