# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class FormUtil : JObject {
    static [object] $instance = $null

    static FormUtil() {
        [FormUtil]::instance = [FormUtil]::new().jinit_FormUtil_0()
    }

    [void] initFields_FormUtil() {
    }

    [object] jinit_FormUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_FormUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [FormUtil]::instance
        return $null
    }
    [object] createFormRectangle_0() {
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $pointFactory = [PointFactory]::getInstance_0()
        $rectangle = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2(30, 10), [JR]::i32($displayInfo.getLastWidth_0() - 30), [JR]::i32($displayInfo.getLastHeight_0() - 35))
        return $rectangle
        return $null
    }
}


