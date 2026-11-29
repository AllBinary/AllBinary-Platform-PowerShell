# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonRecognizer : JObject {
    [object] $logUtil = $null
    [object] $rectangleCollisionUtil = $null
    [object] $upGameKeyEventHandler = $null
    [object] $downGameKeyEventHandler = $null
    [object] $lastPressedTouchButtonInput = $null
    [object] $currentlyPressedTouchButtonSingleton = $null
    [object] $releaseHelper = $null

    [void] initFields_TouchButtonRecognizer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.rectangleCollisionUtil = [RectangleCollisionUtil]::getInstance_0()
        $this.upGameKeyEventHandler = [UpGameKeyEventHandler]::getInstance_0()
        $this.downGameKeyEventHandler = [DownGameKeyEventHandler]::getInstance_0()
        $this.lastPressedTouchButtonInput = [BasicTouchInputFactory]::getInstance_0().NONE
        $this.currentlyPressedTouchButtonSingleton = [CurrentlyPressedTouchButtonSingleton]::getInstance_0()
    }
    [object] jinit_TouchButtonRecognizer_0() {
        $this.jinit_JObject_0()
        $this.initFields_TouchButtonRecognizer()
        if ([TouchScreenFactory]::getInstance_0().isMultiTouch_0()) {
            $this.releaseHelper = [MultitouchReleaseHelper]::new().jinit_MultitouchReleaseHelper_1($this)
        } else {
            $this.releaseHelper = [ReleaseHelper]::new().jinit_ReleaseHelper_1($this)
        }
        return $this
    }
    [void] processRelease_2($touchButtonInput, $deviceId) {
        $this.releaseHelper.release_2($touchButtonInput, $deviceId)
        $gameKeyEvent = $touchButtonInput.getGameKeyEvent_0()
        $this.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
        $this.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
        $this.currentlyPressedTouchButtonSingleton.remove_1($touchButtonInput)
    }
    [object] releaseTouchButtonInput_3($x, $y, $deviceId) {
        $touchButtonInput = $this.lastPressedTouchButtonInput
        if ($this.currentlyPressedTouchButtonSingleton.contains_1($touchButtonInput)) {
            $this.lastPressedTouchButtonInput = [BasicTouchInputFactory]::getInstance_0().NONE
            $this.processRelease_2($touchButtonInput, $deviceId)
            return $true
        } else {
            $list = [TouchButtonFactory]::getInstance_0().getList_0()
            $rectangle = $null
            $point = $null
            $touchButton = $null
            $index = [JR]::i32($list.size_0() - 1)
            for (; ($index -ge 0); $index--) {
                $touchButton = $list.objectArray[$index]
                $rectangle = $touchButton.getRectangle_0()
                $point = $rectangle.getPoint_0()
                if ($this.rectangleCollisionUtil.isInside_6($point.getX_0(), $point.getY_0(), $rectangle.getMaxX_0(), $rectangle.getMaxY_0(), $x, $y)) {
                    $touchButtonInput = $touchButton.getTouchButtonInput_0()
                    $this.processRelease_2($touchButtonInput, $deviceId)
                    return $true
                }
            }
        }
        return $false
        return $null
    }
    [object] pressTouchButtonInput_3($x, $y, $deviceId) {
        $list = [TouchButtonFactory]::getInstance_0().getList_0()
        $rectangle = $null
        $point = $null
        $touchButton = $null
        $touchButtonInput = $null
        $gameKeyEvent = $null
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $touchButton = $list.objectArray[$index]
            $rectangle = $touchButton.getRectangle_0()
            $point = $rectangle.getPoint_0()
            if ($this.rectangleCollisionUtil.isInside_6($point.getX_0(), $point.getY_0(), $rectangle.getMaxX_0(), $rectangle.getMaxY_0(), $x, $y)) {
                $touchButtonInput = $touchButton.getTouchButtonInput_0()
                if ((-not $this.currentlyPressedTouchButtonSingleton.contains_1($touchButtonInput))) {
                    $this.releaseHelper.release_2($touchButtonInput, $deviceId)
                    $this.lastPressedTouchButtonInput = $touchButtonInput
                    $this.currentlyPressedTouchButtonSingleton.add_1($touchButtonInput)
                    $gameKeyEvent = $touchButtonInput.getGameKeyEvent_0()
                    $this.downGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                    $this.downGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
                }
                return $true
            }
        }
        return $false
        return $null
    }
}


