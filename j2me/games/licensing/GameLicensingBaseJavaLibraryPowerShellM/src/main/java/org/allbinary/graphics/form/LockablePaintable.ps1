# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class LockablePaintable : ItemPaintable {
    [object] $animation = $null
    [object] $lockedIndex = 0

    [void] initFields_LockablePaintable() {
        $this.animation = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([LockedResources]::getInstance_0().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance_1(0)
    }
    [object] jinit_LockablePaintable_1($lockedIndex_l) {
        $this.jinit_ItemPaintable_0()
        $this.initFields_LockablePaintable()
        $this.lockedIndex = $lockedIndex_l
        return $this
    }
    [void] paint_4($graphics, $currentIndex, $x, $y) {
        if (([LockedUtil]::getInstance_0().isLocked_0() -and ($currentIndex -ge $this.getLockedIndex_0()))) {
            $this.getAnimation_0().paintXY_3($graphics, $x, $y)
        }
    }
    [object] getLockedIndex_0() {
        return $this.lockedIndex
        return $null
    }
    [object] getAnimation_0() {
        return $this.animation
        return $null
    }
}


