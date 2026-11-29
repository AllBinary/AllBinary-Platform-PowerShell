# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine

class MineWeaponResources : BasicGameResources {
    [object] $DROP_TEXT_RESOURCE = $null
    [object] $DROP_RESOURCE = $null
    [object] $DROP_ICON_RESOURCE = $null
    static [object] $instance = $null

    static MineWeaponResources() {
        [MineWeaponResources]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_MineWeaponResources() {
        $this.DROP_TEXT_RESOURCE = '/mine_drop_text_20_by_20.png'
        $this.DROP_RESOURCE = '/mine_drop_20_by_20.png'
        $this.DROP_ICON_RESOURCE = '/mine_drop_icon_20_by_20.png'
    }
    static [object] getInstance_0() {
        if (([JR]::eq([MineWeaponResources]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [MineWeaponResources]::instance = [MineWeaponResources]::new().jinit_MineWeaponResources_0()
        }
        return [MineWeaponResources]::instance
        return $null
    }
    [object] jinit_MineWeaponResources_0() {
        $this.jinit_BasicGameResources_0()
        $this.initFields_MineWeaponResources()
        $ROOT = '/mine'
        $SMALL = '_20_by_20.png'
        $MEDIUM = $SMALL
        $SIZE_FOUR = $SMALL
        $SIZE_FIVE = $SMALL
        $SIZE_SIX = $SMALL
        $SIZE = [object[]]@($SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX)
        ([BasicGameResources]$this).init_2($ROOT, $SIZE)
        return $this
    }
}


