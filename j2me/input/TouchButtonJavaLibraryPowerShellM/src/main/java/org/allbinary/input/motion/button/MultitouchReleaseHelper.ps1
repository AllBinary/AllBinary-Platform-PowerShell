# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class MultitouchReleaseHelper : ReleaseHelper {

    [void] initFields_MultitouchReleaseHelper() {
    }
    [object] jinit_MultitouchReleaseHelper_1($touchButtonRecognizer_l) {
        $this.jinit_ReleaseHelper_1($touchButtonRecognizer_l)
        $this.initFields_MultitouchReleaseHelper()
        return $this
    }
    [void] release_2($touchButtonInput, $deviceId) {
        $cancelTouchButtonInput = [CancelTouchButtonInputFactory]::getInstance_0().getCancel_1($touchButtonInput)
        $nextTouchButtonInput = $null
        $gameKeyEvent = $null
        $index = [JR]::i32($this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $nextTouchButtonInput = $this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_1($index)
            if (([JR]::eq($cancelTouchButtonInput, $nextTouchButtonInput))) {
                $gameKeyEvent = $nextTouchButtonInput.getGameKeyEvent_0()
                $this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
                $this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
                $this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt_1($index)
            }
        }
    }
}


