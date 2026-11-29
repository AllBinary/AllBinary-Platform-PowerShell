# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PreGameLockablePaintable : LockablePaintable {
    [object] $halfWidth = 0
    [object] $paintableForm = $null

    [void] initFields_PreGameLockablePaintable() {
    }
    [object] jinit_PreGameLockablePaintable_2($paintableForm_l, $lockedIndex_l) {
        $this.jinit_LockablePaintable_1($lockedIndex_l)
        $this.initFields_PreGameLockablePaintable()
        $this.paintableForm = $paintableForm_l
        $this.halfWidth = [JR]::idiv([GameFeatureImageCacheFactory]::getInstance_0().getWithKey_1([LockedResources]::getInstance_0().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth_0(), 2)
        return $this
    }
    [void] paint_4($graphics, $currentIndex, $x, $y) {
        if (([LockedUtil]::getInstance_0().isLocked_0() -and ($this.getPaintableForm_0().getSelectedIndex_0() -ge $this.getLockedIndex_0()))) {
            $this.getAnimation_0().paintXY_3($graphics, [JR]::i32($this.getPaintableForm_0().getDx_0() - $this.halfWidth), [JR]::i32($this.getPaintableForm_0().getDy_0() + 34))
        }
    }
    [object] getPaintableForm_0() {
        return $this.paintableForm
        return $null
    }
}


