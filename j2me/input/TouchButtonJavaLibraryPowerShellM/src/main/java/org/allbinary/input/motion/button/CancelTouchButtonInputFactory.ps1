# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class CancelTouchButtonInputFactory : JObject {
    [object] $cancelInputArray = $null
    static [object] $instance = $null

    static CancelTouchButtonInputFactory() {
        [CancelTouchButtonInputFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_CancelTouchButtonInputFactory() {
        $this.cancelInputArray = [object[]]::new([InputFactory]::getInstance_0().MAX)
    }
    static [object] getInstance_0() {
        if (([JR]::eq([CancelTouchButtonInputFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [CancelTouchButtonInputFactory]::instance = [CancelTouchButtonInputFactory]::new().jinit_CancelTouchButtonInputFactory_0()
        }
        return [CancelTouchButtonInputFactory]::instance
        return $null
    }
    [object] jinit_CancelTouchButtonInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CancelTouchButtonInputFactory()
        $basicTouchInputFactory = [BasicTouchInputFactory]::getInstance_0()
        $index = [JR]::i32($this.cancelInputArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.cancelInputArray[$index] = $basicTouchInputFactory.NONE
        }
        $this.cancelInputArray[$basicTouchInputFactory.UP.getSourceId_0()] = $basicTouchInputFactory.DOWN
        $this.cancelInputArray[$basicTouchInputFactory.DOWN.getSourceId_0()] = $basicTouchInputFactory.UP
        $this.cancelInputArray[$basicTouchInputFactory.LEFT.getSourceId_0()] = $basicTouchInputFactory.RIGHT
        $this.cancelInputArray[$basicTouchInputFactory.RIGHT.getSourceId_0()] = $basicTouchInputFactory.LEFT
        return $this
    }
    [object] getCancel_1($touchButtonInput) {
        return $this.cancelInputArray[$touchButtonInput.getSourceId_0()]
        return $null
    }
}


