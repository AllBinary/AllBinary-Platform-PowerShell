# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonsPaintable : Paintable {
    [object] $foregroundBasicColor = $null
    [object] $foregroundColor = 0
    [object] $basicSetColorUtil = $null
    [object] $touchButtonFactory = $null

    [void] initFields_TouchButtonsPaintable() {
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.touchButtonFactory = [TouchButtonFactory]::getInstance_0()
    }
    [object] jinit_TouchButtonsPaintable_1($basicColor) {
        $this.jinit_Paintable_0()
        $this.initFields_TouchButtonsPaintable()
        $this.foregroundBasicColor = $basicColor
        $this.foregroundColor = $basicColor.intValue_0()
        return $this
    }
    [void] paint_1($graphics) {
        $list = $this.touchButtonFactory.getList_0()
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.foregroundBasicColor, $this.foregroundColor)
        $touchButton = $null
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $touchButton = $list.objectArray[$index]
            $touchButton.paint_1($graphics)
        }
        $index = $list.size_0()
        for (; ((--$index) -ge 0); ) {
            $touchButton = $list.objectArray[$index]
            $touchButton.paintHint_1($graphics)
        }
    }
}


