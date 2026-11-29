# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon

class WeaponLayer : MultiPlayerGameLayer {
    static [string] $jinterfaces = ' TickableInterface '
    [object] $animationInterface = $null
    [object] $initAnimationInterface = $null
    [object] $destroyedAnimationInterface = $null
    [object] $sourceLayerInterface = $null
    [object] $totalDamage = 0
    [object] $initDamage = 0
    [object] $destroyed = $false
    [object] $scoreableInterface = $null
    [object] $movement = $null
    [object] $weaponProperties = $null
    [object] $multiPlayerType = 0
    [object] $collidableWeaponBehavior = $null

    [void] initFields_WeaponLayer() {
        $this.animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        $this.sourceLayerInterface = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
        $this.destroyed = $true
        $this.scoreableInterface = [NoScoreable]::getInstance_0()
        $this.weaponProperties = [WeaponProperties]::NULL_WEAPON_PROPERTIES
        $this.collidableWeaponBehavior = [CollidableWeaponBehavior]::getNullInstance_0()
    }
    [object] jinit_WeaponLayer_8($name, $remoteInfo_l, $multiPlayerType_l, $movement_l, $animationInterface_l, $destroyedAnimationInterface_l, $rectangle, $viewPosition) {
        $this.jinit_MultiPlayerGameLayer_5($remoteInfo_l, [BasicGroupFactory]::getInstance_0().NONE_ARRAY, $name, $rectangle, $viewPosition)
        $this.initFields_WeaponLayer()
        $this.initAnimationInterface = $animationInterface_l
        $this.setAnimationInterface_1($animationInterface_l)
        $this.destroyedAnimationInterface = $destroyedAnimationInterface_l
        $this.movement = $movement_l
        $this.multiPlayerType = $multiPlayerType_l
        return $this
    }
    [void] setCollidableInferface_1($collidableInferface_l) {
        ([MultiPlayerGameLayer]$this).setCollidableInferface_1($collidableInferface_l)
        $this.collidableWeaponBehavior = $this.getCollidableInferface_0()
    }
    [void] initXYZ_3($x, $y, $z) {
        $this.x = $x
        $this.y = $y
        $this.z = $z
    }
    [void] init_5($sourceLayerInterface_l, $angle, $otherAngle, $weaponProperties_l, $scoreable) {
        $this.setWeaponPropertiesP_1($weaponProperties_l)
        $this.setReadyForExplosion_1($false)
        $this.setAnimationInterface_1($this.getInitAnimationInterfaceP_0())
        $this.setOwnerLayerInterface_1($sourceLayerInterface_l)
        $this.collidableWeaponBehavior.init_1($sourceLayerInterface_l)
        $this.setGroupInterfaces_0()
        if ((-not [JR]::isNull($scoreable))) {
            $this.scoreableInterface = $scoreable
        }
        $this.totalDamage = 0
        $this.initDamage = $weaponProperties_l.getDamage_0()
        $this.setDestroyed_1($false)
        $this.movement.init_3($weaponProperties_l.getSpeed_0(), $angle, $otherAngle)
    }
    [void] setGroupInterfaces_0() {
        $basicGroupFactory = [BasicGroupFactory]::getInstance_0()
        if (([JR]::eq($this.sourceLayerInterface.getGroupInterface_0()[0], $basicGroupFactory.ENEMY))) {
            $this.setGroupInterface_1($basicGroupFactory.ENEMY_ARRAY)
        } else {
            $this.setGroupInterface_1($this.sourceLayerInterface.getGroupInterface_0())
        }
    }
    [void] processTick_1($allBinaryLayerManager) {
        if (($this.isExhausted_0() -and (-not $this.isDestroyed_0()))) {
            if ($this.isReadyForExplosion_0()) {
                $indexedAnimationInterface = $this.getAnimationInterface_0()
                $currentFrame = $indexedAnimationInterface.getFrame_0()
                if (($currentFrame -lt [JR]::i32($indexedAnimationInterface.getAnimationSize_0() - 1))) {
                    $indexedAnimationInterface.nextFrame_0()
                } else {
                    $this.setDestroyed_1($true)
                }
            } else {
                $collidableWeaponBehavior_l = $this.getCollidableInferface_0()
                if ($collidableWeaponBehavior_l.isCollided_0()) {
                    $this.setAnimationInterface_1($this.destroyedAnimationInterface)
                    $this.getMovement_0().stop_0()
                    $this.setReadyForExplosion_1($true)
                } else {
                    $this.setDestroyed_1($true)
                }
            }
        }
        $this.movement.process_1($this)
        $this.totalDamage = [JR]::i32($this.totalDamage + $this.weaponProperties.getDissipation_0())
    }
    [object] isDestroyed_0() {
        return $this.destroyed
        return $null
    }
    [void] damage_2($damage, $damageType) {
        $this.totalDamage = [JR]::i32($this.totalDamage + [JR]::imul($damage, $damage))
    }
    [void] givePoints_1($total) {
        $this.scoreableInterface.addPoints_1([JR]::imul([GameConfigurationUtil]::getInstance_0().getCompetitionValue_0(), $total))
    }
    [object] isExhausted_0() {
        if ((($this.totalDamage -gt $this.getInitDamage_0()) -or ($this.totalDamage -lt 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getDamage_1($damageType) {
        if ((-not $this.isExhausted_0())) {
            $total = [JR]::i32($this.getInitDamage_0() - $this.totalDamage)
            $this.givePoints_1($total)
            return $total
        }
        return 0
        return $null
    }
    [void] setDestroyed_1($destroyed_l) {
        $this.destroyed = $destroyed_l
        if ($this.isDestroyed_0()) {
            $this.scoreableInterface = [NoScoreable]::getInstance_0()
            [DestroyedLayerProcessor]::getInstance_0().add_1($this)
        }
    }
    [object] getInitDamage_0() {
        return $this.initDamage
        return $null
    }
    [void] setAnimationInterface_1($animationInterface_l) {
        $this.animationInterface = $animationInterface_l
    }
    [object] getAnimationInterface_0() {
        return $this.animationInterface
        return $null
    }
    [object] getInitAnimationInterfaceP_0() {
        return $this.initAnimationInterface
        return $null
    }
    [void] setInitAnimationInterfaceP_1($initAnimationInterface_l) {
        $this.initAnimationInterface = $initAnimationInterface_l
    }
    [object] getDestroyedAnimationInterface_0() {
        return $this.destroyedAnimationInterface
        return $null
    }
    [object] getOwnerLayerInterface_0() {
        return $this.sourceLayerInterface
        return $null
    }
    [void] setOwnerLayerInterface_1($sourceLayerInterface_l) {
        $this.sourceLayerInterface = $sourceLayerInterface_l
    }
    [void] paint_1($graphics) {
        $viewPosition = $this.getViewPosition_0()
        $this.animationInterface.paintXY_3($graphics, [JR]::i32($viewPosition.getX_0() - $this.getHalfWidth_0()), [JR]::i32($viewPosition.getY_0() - $this.getHalfHeight_0()))
    }
    [void] paintThreed_1($graphics) {
        $viewPosition = $this.getViewPosition_0()
        $this.animationInterface.paintThreedXYZ_4($graphics, [JR]::i32($viewPosition.getX_0() - $this.getHalfWidth_0()), [JR]::i32($viewPosition.getY_0() - $this.getHalfHeight_0()), [JR]::i32($viewPosition.getZ_0() - $this.getHalfDepth_0()))
    }
    [object] getMovement_0() {
        return $this.movement
        return $null
    }
    [void] setMovement_1($movement_l) {
        $this.movement = $movement_l
    }
    [object] getType_0() {
        return [WeaponLayer]::getStaticType_0()
        return $null
    }
    static [object] getStaticType_0() {
        return 0
        return $null
    }
    [object] getMultiPlayerType_0() {
        return $this.multiPlayerType
        return $null
    }
    [void] setWeaponPropertiesP_1($weaponProperties_l) {
        $this.weaponProperties = $weaponProperties_l
    }
    [object] getWeaponPropertiesP_0() {
        return $this.weaponProperties
        return $null
    }
    [object] implmentsTickableInterface_0() {
        return $true
        return $null
    }
    [void] set_1($gl) {
        $this.initAnimationInterface.set_1($gl)
    }
}


