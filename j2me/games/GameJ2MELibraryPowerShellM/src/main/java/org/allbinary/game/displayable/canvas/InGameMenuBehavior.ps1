# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class InGameMenuBehavior : BaseMenuBehavior {
    static [object] $instanceC = $null

    static InGameMenuBehavior() {
        [InGameMenuBehavior]::instanceC = [InGameMenuBehavior]::new().jinit_InGameMenuBehavior_0()
    }

    [void] initFields_InGameMenuBehavior() {
    }

    [object] jinit_InGameMenuBehavior_0() {
        $this.jinit_BaseMenuBehavior_0()
        $this.initFields_InGameMenuBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [InGameMenuBehavior]::instanceC
        return $null
    }
    [void] onDisplayChangeEvent_2($allBinaryGameCanvas, $displayChangeEvent) {
        $allBinaryGameCanvas.updateMenuFromEvent_1($displayChangeEvent)
    }
    [void] initSpecialPaint_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.setNonBotPaintableP_1([GameCanvasNonBotPaintable]::new().jinit_GameCanvasNonBotPaintable_1($allBinaryGameCanvas))
    }
    [void] initMenu_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.initMenu2_0()
    }
    [void] updateMenu_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.initMenu2_0()
    }
    [void] popupMenu_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.popupMenu2_0()
    }
    [void] closeMenu_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.closeMenu2_0()
    }
}


