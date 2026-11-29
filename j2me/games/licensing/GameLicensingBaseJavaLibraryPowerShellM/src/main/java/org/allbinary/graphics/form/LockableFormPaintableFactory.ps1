# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class LockableFormPaintableFactory : ItemPaintableFactory {
    [object] $lockedIndex = 0

    [void] initFields_LockableFormPaintableFactory() {
    }
    [object] jinit_LockableFormPaintableFactory_1($lockedIndex_l) {
        $this.jinit_ItemPaintableFactory_0()
        $this.initFields_LockableFormPaintableFactory()
        $this.lockedIndex = $lockedIndex_l
        return $this
    }
    [object] getInstanceItemPaintable_1($paintableForm) {
        return [LockablePaintable]::new().jinit_LockablePaintable_1($this.lockedIndex)
        return $null
    }
}


