# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class CanvasUtil : JObject {

    [void] initFields_CanvasUtil() {
    }
    [object] jinit_CanvasUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CanvasUtil()
        return $this
    }
    static [object] getKeyName_1($key) {
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        if (([JR]::eq($key, [Canvas]::UP))) {
            return $commonPhoneStrings.UP
        } elseif (([JR]::eq($key, [Canvas]::DOWN))) {
            return $commonPhoneStrings.DOWN
        } elseif (([JR]::eq($key, [Canvas]::RIGHT))) {
            return $commonPhoneStrings.RIGHT
        } elseif (([JR]::eq($key, [Canvas]::LEFT))) {
            return $commonPhoneStrings.LEFT
        } elseif (([JR]::eq($key, [Canvas]::FIRE))) {
            return $commonPhoneStrings.FIRE
        }
        return 'UNKNOWN KEY'
        return $null
    }
}


