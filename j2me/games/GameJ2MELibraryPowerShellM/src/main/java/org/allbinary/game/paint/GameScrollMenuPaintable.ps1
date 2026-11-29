# Generated Code Do Not Modify
# package org.allbinary.game.paint

class GameScrollMenuPaintable : BasicGameDemoPaintable {
    static [string] $jinterfaces = ' ColorChangeListener '

    [void] initFields_GameScrollMenuPaintable() {
    }
    [object] jinit_GameScrollMenuPaintable_4($mainDemoStatePaintable_l, $ownershipPaintable_l, $helpPaintableInterface_l, $basicColor) {
        $this.jinit_BasicGameDemoPaintable_3($mainDemoStatePaintable_l, $ownershipPaintable_l, $helpPaintableInterface_l)
        $this.initFields_GameScrollMenuPaintable()
        $this.setColor_1($basicColor)
        [ColorChangeEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] setState_1($state) {
        $this.setCurrentStatePaintable_1($this.getMainDemoStatePaintable_0())
    }
    [void] onEvent_1($eventObject) {
    }
    [void] setColor_1($basicColor) {
        $mainGameDemoStatePaintable = $this.getMainDemoStatePaintable_0()
        $formPaintable = $mainGameDemoStatePaintable.getMenuPaintableInterface_0()
        $scrollSelectionForm = $formPaintable.getForm_0()
        $mainGameDemoStatePaintable.getOwnershipPaintableInterface_0().setBasicColorP_1($basicColor)
        $scrollSelectionForm.setButtonBasicColor_1($basicColor)
        $item = $null
        $stringComponent = $null
        $index = [JR]::i32($scrollSelectionForm.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $item = $scrollSelectionForm.get_1($index)
            $stringComponent = $item.getLabelStringComponent_0()
            if ((-not [JR]::isNull($stringComponent))) {
                $stringComponent.setForegroundBasicColor_1($basicColor)
            }
        }
    }
}


