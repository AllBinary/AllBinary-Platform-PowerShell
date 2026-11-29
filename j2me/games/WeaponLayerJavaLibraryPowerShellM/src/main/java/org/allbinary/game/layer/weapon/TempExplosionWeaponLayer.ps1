# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class TempExplosionWeaponLayer : SimpleWeaponLayer {
    [object] $weaponProperties = $null
    [object] $timeDelayHelper = $null

    [void] initFields_TempExplosionWeaponLayer() {
        $this.weaponProperties = [WeaponProperties]::new().jinit_WeaponProperties_5((-1L), (-1L), 0, 1000, [JR]::i16(0))
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(0)
    }
    [object] jinit_TempExplosionWeaponLayer_6($name, $movement_l, $animationInterface_l, $rectangle, $viewPosition, $timeDelay) {
        $this.jinit_SimpleWeaponLayer_8($name, [RemoteInfo]::REMOTE_INFO, [JR]::i32(-1), $movement_l, $animationInterface_l, [SimpleWeaponLayer]::createDestroyed_0(), $rectangle, $viewPosition)
        $this.initFields_TempExplosionWeaponLayer()
        $this.timeDelayHelper.delay = $timeDelay
        return $this
    }
    [void] processTick_1($allBinaryLayerManager) {
        if ($this.timeDelayHelper.isTime_1([GameTickTimeDelayHelperFactory]::getInstance_0().startTime)) {
            $this.getCollidableInferface_0().collide_2($this, $this)
            $this.totalDamage = [JR]::i32($this.getInitDamage_0() + 1)
        }
        ([SimpleWeaponLayer]$this).processTick_1($allBinaryLayerManager)
    }
}


