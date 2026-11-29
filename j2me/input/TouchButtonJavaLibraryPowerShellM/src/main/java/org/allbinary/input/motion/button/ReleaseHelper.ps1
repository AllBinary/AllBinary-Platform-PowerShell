# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class ReleaseHelper : JObject {
    [object] $touchButtonRecognizer = $null

    [void] initFields_ReleaseHelper() {
    }
    [object] jinit_ReleaseHelper_1($touchButtonRecognizer_l) {
        $this.jinit_JObject_0()
        $this.initFields_ReleaseHelper()
        $this.touchButtonRecognizer = $touchButtonRecognizer_l
        return $this
    }
    [void] release_2($touchButtonInput, $deviceId) {
        $nextTouchButtonInput = $null
        $gameKeyEvent = $null
        $index = [JR]::i32($this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $nextTouchButtonInput = $this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.get_1($index)
            $gameKeyEvent = $nextTouchButtonInput.getGameKeyEvent_0()
            $this.touchButtonRecognizer.upGameKeyEventHandler.fireEvent_1($gameKeyEvent)
            $this.touchButtonRecognizer.upGameKeyEventHandler.getInstanceForDevice_1($deviceId).fireEvent_1($gameKeyEvent)
            $this.touchButtonRecognizer.currentlyPressedTouchButtonSingleton.removeAt_1($index)
        }
    }
}


