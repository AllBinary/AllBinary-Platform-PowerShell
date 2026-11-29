# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine

class MineLayer : SimpleWeaponLayer {
    [object] $viewPositionEventHandler = $null
    static [object] $NAME = 'MineLayer'

    [void] initFields_MineLayer() {
        $this.viewPositionEventHandler = [ViewPositionEventHandler]::getInstance_0()
    }
    [object] jinit_MineLayer_1($viewPosition) {
        $this.jinit_SimpleWeaponLayer_8([MineLayer]::NAME, [RemoteInfo]::REMOTE_INFO, [JR]::i32(-1), [NoMovementFactory]::getInstance_0().getMovmentInstance_0(), [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().get_1([MineWeaponResources]::getInstance_0().RESOURCE).getInstance_1(0), [SimpleWeaponLayer]::createDestroyed_0(), [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 10, 10), $viewPosition)
        $this.initFields_MineLayer()
        return $this
    }
    [void] initXYZ_3($x, $y, $z) {
        $this.setPosition_3([JR]::i32($x + 5), [JR]::i32($y + 5), $z)
        $this.viewPositionEventHandler.addListener_1($this)
        [SecondaryPlayerQueueFactory]::getInstance_0().add_1([DropWeaponSound]::getInstance_0())
    }
    [void] damage_2($damage, $damageType) {
        $this.totalDamage = [JR]::i32($this.getInitDamage_0() + 1)
    }
    [object] getDamage_1($damageType) {
        ([SimpleWeaponLayer]$this).getDamage_1($damageType)
        return $this.getInitDamage_0()
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        ([SimpleWeaponLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            $this.viewPositionEventHandler.removeListener_1($this)
        }
    }
}


