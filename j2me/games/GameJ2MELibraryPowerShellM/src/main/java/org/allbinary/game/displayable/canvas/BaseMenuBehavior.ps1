# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BaseMenuBehavior : JObject {
    static [object] $instance = $null

    static BaseMenuBehavior() {
        [BaseMenuBehavior]::instance = [BaseMenuBehavior]::new().jinit_BaseMenuBehavior_0()
    }

    [void] initFields_BaseMenuBehavior() {
    }

    [object] jinit_BaseMenuBehavior_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseMenuBehavior()
        return $this
    }
    static [object] getInstance_0() {
        return [BaseMenuBehavior]::instance
        return $null
    }
    [void] onDisplayChangeEvent_2($allBinaryGameCanvas, $displayChangeEvent) {
    }
    [void] initSpecialPaint_1($allBinaryGameCanvas) {
        $allBinaryGameCanvas.setNonBotPaintableP_1([NullPaintable]::getInstance_0())
    }
    [void] initMenu_1($allBinaryGameCanvas) {
    }
    [void] updateMenu_1($allBinaryGameCanvas) {
    }
    [void] popupMenu_1($allBinaryGameCanvas) {
    }
    [void] closeMenu_1($allBinaryGameCanvas) {
    }
}


