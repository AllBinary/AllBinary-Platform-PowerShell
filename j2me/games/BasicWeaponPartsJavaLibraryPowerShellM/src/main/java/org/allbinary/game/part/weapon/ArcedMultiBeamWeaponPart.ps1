# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon

class ArcedMultiBeamWeaponPart : BasicWeaponPart {
    [object] $weaponLayerCircularStaticPool = $null
    [object] $total = 0
    [object] $TOTAL_ANGLE = 0

    [void] initFields_ArcedMultiBeamWeaponPart() {
        $this.TOTAL_ANGLE = [JR]::d2i([AngleFactory]::getInstance_0().TOTAL_ANGLE)
    }
    [object] jinit_ArcedMultiBeamWeaponPart_7($animationInterface_l, $sourceLayerInterface, $weaponLayerCircularStaticPool_l, $total_l, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l) {
        $this.jinit_BasicWeaponPart_5($animationInterface_l, $sourceLayerInterface, $weaponProperties_l, $scoreableInterface_l, $relativeRelationship_l)
        $this.initFields_ArcedMultiBeamWeaponPart()
        $this.total = $total_l
        $this.weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool_l
        return $this
    }
    [void] processScore_5($allbinaryLayerManager, $angle, $otherAngle, $weaponProperties_l, $scoreableInterface_l) {
        $increment = [JR]::i16(([JR]::idiv(([JR]::i32($this.total - 1)), $this.TOTAL_ANGLE)))
        $minAngle = [JR]::i16(([JR]::i32($angle - (([int]([JR]::imul($increment, $this.total)) -shr 1)))))
        $next = 0
        $weaponLayer = $null
        $index = 0
        for (; ($index -lt $this.total); $index++) {
            $weaponLayer = $this.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8($this.getOwnerLayerInterface_0(), $this.relativeRelationship.getX_0(), $this.relativeRelationship.getY_0(), 0, ([JR]::i32($minAngle + $increment)), $otherAngle, $weaponProperties_l, $scoreableInterface_l)
            $allbinaryLayerManager.append_1($weaponLayer)
            $next = [JR]::i32($next + $increment)
        }
    }
}


