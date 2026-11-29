# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PreGameLockableFormPaintableFactory : ItemPaintableFactory {
    [object] $lockedIndex = 0

    [void] initFields_PreGameLockableFormPaintableFactory() {
    }
    [object] jinit_PreGameLockableFormPaintableFactory_1($lockedIndex_l) {
        $this.jinit_ItemPaintableFactory_0()
        $this.initFields_PreGameLockableFormPaintableFactory()
        $this.lockedIndex = $lockedIndex_l
        return $this
    }
    [object] getInstanceItemPaintable_1($paintableForm) {
        return [PreGameLockablePaintable]::new().jinit_PreGameLockablePaintable_2($paintableForm, $this.lockedIndex)
        return $null
    }
}


