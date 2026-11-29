# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSScrollSelectionFormFactory : JObject {

    [void] initFields_RTSScrollSelectionFormFactory() {
    }

    [object] jinit_RTSScrollSelectionFormFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RTSScrollSelectionFormFactory()
        return $this
    }
    static [object] getInstance_2($formLabel, $items) {
        $basicColorFactory = [BasicColorFactory]::getInstance_0()
        $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $menuX = [JR]::i32([CommonButtons]::getInstance_0().STANDARD_BUTTON_SIZE + $touchButtonLocationHelper.getColumnsRemainderHalf_0())
        $width = [JR]::i32($displayInfo.getLastWidth_0() - ([JR]::imul($menuX, 2)))
        $menuRectangle = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().createXY_2($menuX, 16), $width, [CommonButtons]::getInstance_0().STANDARD_BUTTON_SIZE)
        return [MultipleScrollSelectionHorizontalForm]::createForm_7($formLabel, $items, $menuRectangle, [FormTypeFactory]::getInstance_0().HORIZONTAL_FORM, 0, $basicColorFactory.BLACK, $basicColorFactory.WHITE)
        return $null
    }
}


