# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

class StraightMultiProjectileWeaponPart : BasicWeaponPart {
    [object] $weaponLayerCircularStaticPool = $null
    [object] $total = 0
    [object] $noDecimalTrigTable = $null

    [void] initFields_StraightMultiProjectileWeaponPart() {
        $this.noDecimalTrigTable = [NoDecimalTrigTable]::getInstance_0()
    }
    static [object] createStraightMultiProjectileWeaponPart_2($animationInterface_l, $weaponLayerCircularStaticPool_l) {
        return [StraightMultiProjectileWeaponPart]::new().jinit_StraightMultiProjectileWeaponPart_7($animationInterface_l, [AllBinaryLayer]::NULL_ALLBINARY_LAYER, $weaponLayerCircularStaticPool_l, 2, [WeaponProperties]::NULL_WEAPON_PROPERTIES, [NoScoreable]::getInstance_0(), [RelativeRelationship]::NULL_RELATIVE_RELATIONSHIP)
        return $null
    }
    [object] jinit_StraightMultiProjectileWeaponPart_7($animationInterface_l, $sourceLayerInterface, $weaponLayerCircularStaticPool_l, $total_l, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l) {
        $this.jinit_BasicWeaponPart_5($animationInterface_l, $sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l)
        $this.initFields_StraightMultiProjectileWeaponPart()
        $this.total = $total_l
        $this.weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool_l
        return $this
    }
    [void] processScore_5($allbinaryLayerManager, $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l) {
        $sourceLayerInterface = $this.getOwnerLayerInterface_0()
        $reducedWidth = ([JR]::idiv([JR]::imul($sourceLayerInterface.getWidth_0(), 8), 10))
        $halfWidth = (([int]$reducedWidth -shr 1))
        $x = $this.relativeRelationship.getX_0()
        $y = $this.relativeRelationship.getY_0()
        $sine = 0L
        $beamX = 0
        $cosine = 0L
        $beamY = 0
        $weaponLayer = $null
        $increment = [JR]::idiv($reducedWidth, ([JR]::i32($this.total - 1)))
        $next = [JR]::i32(-$halfWidth)
        $index = 0
        for (; ($index -lt $this.total); $index++) {
            $sine = ([JR]::lmul([long]($next), $this.noDecimalTrigTable.sin_1($angle)))
            $beamX = [JR]::i32(([JR]::ldiv($sine, [long]($this.noDecimalTrigTable.SCALE))))
            $cosine = ([JR]::lmul([long]($next), $this.noDecimalTrigTable.cos_1($angle)))
            $beamY = [JR]::i32(-[JR]::i32(([JR]::ldiv($cosine, [long]($this.noDecimalTrigTable.SCALE)))))
            $weaponLayer = $this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($sourceLayerInterface, [JR]::i32($x + $beamX), [JR]::i32($y + $beamY), 0, $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l)
            $allbinaryLayerManager.append_1($weaponLayer)
            $next = [JR]::i32($next + $increment)
        }
    }
}


