# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller

class FlockingAI : BasicAI {
    [object] $allowedDistance = 0

    [void] initFields_FlockingAI() {
    }
    [object] jinit_FlockingAI_3($hashtable, $ownerLayerInterface_l, $gameInput_l) {
        $this.jinit_BasicAI_2($ownerLayerInterface_l, $gameInput_l)
        $this.initFields_FlockingAI()
        $allowedDistance_l = $hashtable.get_1([BasePatrolAI]::MAX_DISTANCE)
        $this.allowedDistance = $allowedDistance_l.intValue_0()
        return $this
    }
    [void] processAI_1($allBinaryLayerManager) {
        $maxDistance = 0
        $farAllbinaryLayer = [AllBinaryLayer]::NULL_ALLBINARY_LAYER
        $groupLayerManagerListener = [GroupLayerManagerListener]::getInstance_0()
        $list = $groupLayerManagerListener.getList_1([BasicGroupFactory]::getInstance_0().ENEMY)
        $size = $list.size_0()
        $allBinaryLayer = $null
        $ownerLayerInterface_l = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $allBinaryLayer = $list.get_1($index)
            if (($allBinaryLayer.getType_0() -ne [WeaponLayer]::getStaticType_0())) {
                $distance = $this.getXYDistance_1($allBinaryLayer)
                if (($distance -gt $maxDistance)) {
                    $maxDistance = $distance
                    $farAllbinaryLayer = $allBinaryLayer
                    if (($distance -gt $this.allowedDistance)) {
                        break
                    }
                }
            }
        }
        if (($maxDistance -gt $this.allowedDistance)) {
            if ((-not [JR]::eq($farAllbinaryLayer, [AllBinaryLayer]::NULL_ALLBINARY_LAYER))) {
                $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
                if (($farAllbinaryLayer.getXP_0() -lt $ownerLayerInterface_l.getXP_0())) {
                    $this.processKeyAI_1([Canvas]::LEFT)
                } elseif (($farAllbinaryLayer.getXP_0() -gt $ownerLayerInterface_l.getXP_0())) {
                    $this.processKeyAI_1([Canvas]::RIGHT)
                } elseif (($farAllbinaryLayer.getYP_0() -gt $ownerLayerInterface_l.getYP_0())) {
                    $this.processKeyAI_1([Canvas]::UP)
                } elseif (($farAllbinaryLayer.getYP_0() -lt $ownerLayerInterface_l.getYP_0())) {
                    $this.processKeyAI_1([Canvas]::DOWN)
                }
            }
        }
    }
    [object] getXYDistance_1($allBinaryLayer) {
        $ownerLayerInterface_l = $this.getOwnerLayerInterface_0()
        $xTotalDistance = [JR]::i32(([JR]::i32($allBinaryLayer.getXP_0() + $allBinaryLayer.getHalfWidth_0())) - ([JR]::i32($ownerLayerInterface_l.getXP_0() + $ownerLayerInterface_l.getHalfWidth_0())))
        $yTotalDistance = [JR]::i32(([JR]::i32($allBinaryLayer.getYP_0() + $allBinaryLayer.getHalfHeight_0())) - ([JR]::i32($ownerLayerInterface_l.getYP_0() + $ownerLayerInterface_l.getHalfHeight_0())))
        $mathUtil = [MathUtil]::getInstance_0()
        $totalDistance = [JR]::i32($mathUtil.abs_1($xTotalDistance) + $mathUtil.abs_1($yTotalDistance))
        return $totalDistance
        return $null
    }
}


