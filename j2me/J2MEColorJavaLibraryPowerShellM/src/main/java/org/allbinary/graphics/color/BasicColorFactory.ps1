# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class BasicColorFactory : JObject {
    [object] $NULL_COLOR = $null
    [object] $TAN = $null
    [object] $SKIN_PINK = $null
    [object] $RED = $null
    [object] $LIGHT_RED = $null
    [object] $DARK_GREEN = $null
    [object] $GREEN = $null
    [object] $LIGHT_GREEN = $null
    [object] $PURPLE = $null
    [object] $BLUE = $null
    [object] $LIGHT_BLUE = $null
    [object] $VERY_LIGHT_BLUE = $null
    [object] $PUCE = $null
    [object] $AQUA = $null
    [object] $YELLOW = $null
    [object] $PINK = $null
    [object] $BLACK = $null
    [object] $GREY = $null
    [object] $LIGHT_GREY = $null
    [object] $DARK_GREY = $null
    [object] $ORANGE = $null
    [object] $BROWN = $null
    [object] $WHITE = $null
    [object] $TRANSPARENT_COLOR = $null
    [object] $TRANSPARENT_GREY = $null
    [object] $TRANSPARENT_BLACK = $null
    [object] $TRANSPARENT_RED = $null
    [object] $CLEAR_COLOR = $null
    [object] $BORDER_COLOR = $null
    static [object] $instance = $null

    static BasicColorFactory() {
        [BasicColorFactory]::instance = [BasicColorFactory]::new().jinit_BasicColorFactory_0()
    }

    [void] initFields_BasicColorFactory() {
        $this.NULL_COLOR = $this.createInstanceARGB_5(255, 255, 255, 255, 'null color')
        $this.TAN = $this.createInstance_1(0xE9D8B5)
        $this.SKIN_PINK = $this.createInstance_1(0xFDCECE)
        $this.RED = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0xFF0000, 'red')
        $this.LIGHT_RED = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0xFFA0A0, 'light red')
        $this.DARK_GREEN = $this.createInstance_1(0x00FF00)
        $this.GREEN = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0x00DD00, 'green')
        $this.LIGHT_GREEN = $this.createInstance_1(0x007700)
        $this.PURPLE = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0x400040, 'purple')
        $this.BLUE = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0x0000FF, 'blue')
        $this.LIGHT_BLUE = $this.createInstance_1(0x00aaff)
        $this.VERY_LIGHT_BLUE = $this.createInstance_1(0x000033)
        $this.PUCE = $this.createInstance_1(0xFF00AA)
        $this.AQUA = $this.createInstance_1(0x00FFFF)
        $this.YELLOW = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0xFFFF00, 'yellow')
        $this.PINK = $this.createInstance_1(0xFF00FF)
        $this.BLACK = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0x000000, 'black')
        $this.GREY = $this.createInstanceAN_3([BasicColorUtil]::getInstance_0().ALPHA, 0xAAAAAA, 'grey')
        $this.LIGHT_GREY = $this.createInstance_1(0xC0C0C0)
        $this.DARK_GREY = $this.createInstance_1(0x404040)
        $this.ORANGE = $this.createInstance_1(0xe07718)
        $this.BROWN = $this.createInstance_1(0x956B00)
        $this.WHITE = $this.createInstance_1(0xFFFFFF)
        $this.TRANSPARENT_COLOR = $this.createInstanceAN_3(0x00000000, 0x000000, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.TRANSPARENT_GREY = $this.createInstanceAN_3(0x52000000, 0xECECEC, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.TRANSPARENT_BLACK = $this.createInstanceAN_3(0x52000000, 0x000000, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.TRANSPARENT_RED = $this.createInstanceAN_3(0x52000000, 0xFF0000, [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.CLEAR_COLOR = $this.BLACK
        $this.BORDER_COLOR = $this.WHITE
    }

    [object] jinit_BasicColorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicColorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicColorFactory]::instance
        return $null
    }
    [object] createInstance_1($value) {
        return [BasicColor]::new().jinit_BasicColor_3([BasicColorUtil]::getInstance_0().ALPHA, $value, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] createInstanceA_2($alphaValue, $value) {
        return [BasicColor]::new().jinit_BasicColor_3($alphaValue, $value, [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] createInstanceAN_3($alphaValue, $value, $name) {
        return [BasicColor]::new().jinit_BasicColor_3($alphaValue, $value, $name)
        return $null
    }
    [object] createInstanceARGB_5($alphaValue, $r, $g, $b, $name) {
        $ALPHA_MASK = 0xFF000000
        return [BasicColor]::new().jinit_BasicColor_3($alphaValue, [JR]::i32([JR]::i32([JR]::i32((((([int]$alphaValue -shl 24)) -band $ALPHA_MASK)) + (((([int]$r -shl 16)) -band 0x00FF0000))) + (((([int]$g -shl 8)) -band 0x0000FF00))) + (($b -band 0x000000FF))), [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
}


