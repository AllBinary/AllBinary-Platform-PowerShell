# Generated Code Do Not Modify
# package org.allbinary.game.paint

class MainGameDemoStatePaintable : Paintable {
    [object] $ownershipPaintableInterface = $null
    [object] $menuPaintableInterface = $null

    [void] initFields_MainGameDemoStatePaintable() {
    }
    [object] jinit_MainGameDemoStatePaintable_2($ownershipPaintableInterface_l, $menuPaintableInterface_l) {
        $this.jinit_Paintable_0()
        $this.initFields_MainGameDemoStatePaintable()
        $this.ownershipPaintableInterface = $ownershipPaintableInterface_l
        $this.menuPaintableInterface = $menuPaintableInterface_l
        return $this
    }
    [void] paint_1($graphics) {
        $this.menuPaintableInterface.paint_1($graphics)
        $this.ownershipPaintableInterface.paint_1($graphics)
    }
    [object] getOwnershipPaintableInterface_0() {
        return $this.ownershipPaintableInterface
        return $null
    }
    [object] getMenuPaintableInterface_0() {
        return $this.menuPaintableInterface
        return $null
    }
}


