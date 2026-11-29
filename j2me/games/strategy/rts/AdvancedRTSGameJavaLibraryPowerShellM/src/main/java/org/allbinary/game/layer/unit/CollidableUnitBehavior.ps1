# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class CollidableUnitBehavior : CollidableRTSBehavior {
    [object] $layerPartialCellPositionsUtil = $null
    [object] $simpleSteeringVisitor = $null

    [void] initFields_CollidableUnitBehavior() {
        $this.layerPartialCellPositionsUtil = [LayerPartialCellPositionsUtil]::getInstance_0()
        $this.simpleSteeringVisitor = [CollidableUnitBehavior_SimpleSteeringVisitor]::new().jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0()
    }
    [object] jinit_CollidableUnitBehavior_1($collidable_l) {
        $this.jinit_CollidableRTSBehavior_1($collidable_l)
        $this.initFields_CollidableUnitBehavior()
        return $this
    }
    [void] collideNone_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $this.chase_2($ownerLayer, $collidableInterfaceCompositeInterface)
        $rtsLayer = $collidableInterfaceCompositeInterface
        if (($rtsLayer.getType_0() -eq [UnitLayer]::getStaticType_0())) {
            $this.collideUnit_2($ownerLayer, $rtsLayer)
        }
    }
    [object] steer_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $ownerUnitLayer = $ownerLayer
        $unitLayer = $collidableInterfaceCompositeInterface
        $angleInfo2 = $unitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
        $angleInfo = $ownerUnitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
        $angle = [JR]::i32($angleInfo.getAngle_0() - $angleInfo2.getAngle_0())
        if ((($angle -lt 90) -or ($angle -gt 270))) {
            return $true
        } elseif ((($angle -ge 90) -or ($angle -le 270))) {
            $ownerUnitLayer.getGameKeyEventList_0().add_1([GameKeyEventFactory]::getInstance_0().getInstanceForKey_2($ownerUnitLayer, [Canvas]::RIGHT))
            return $false
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Error'))
        return $null
    }
    [void] chase_2($ownerLayer, $collidableInterfaceCompositeInterface) {
        $rtsLayer = $collidableInterfaceCompositeInterface
        if (($rtsLayer.getType_0() -eq [UnitLayer]::getStaticType_0())) {
            if ((-not $this.simpleSteeringVisitor.getList_0().contains_1($collidableInterfaceCompositeInterface))) {
                $this.simpleSteeringVisitor.getList_0().add_1($collidableInterfaceCompositeInterface)
            }
            $ownerUnitLayer = $ownerLayer
            $list = $ownerUnitLayer.getUnitWaypointBehavior_0().getSteeringVisitorList_0()
            if ((-not $list.contains_1($this.simpleSteeringVisitor))) {
                $list.add_1($this.simpleSteeringVisitor)
            }
        }
    }
    [void] collideUnit_2($ownerLayer, $unitLayer) {
        $ownerUnitLayer = $ownerLayer
        $partialPositionList = [UnitLayer]::getPartialpositionlist_0()
        $geographicMapCompositeInterface = $ownerUnitLayer.allBinaryGameLayerManagerP
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $basicGeographicMap = $geographicMapInterface
        $dropCellPositionHistory = [DropCellPositionHistory]::getInstance_0()
        $tiledLayerUtil = [TiledLayerUtil]::getInstance_0()
        $tiledLayer = $basicGeographicMap.getAllBinaryTiledLayer_0()
        if ((($ownerLayer.getXP_0() -lt $unitLayer.getXP_0()) -and ($ownerLayer.getX2_0() -gt $unitLayer.getXP_0()))) {
            $diff = [JR]::i32($ownerLayer.getWidth_0() + 1)
            $this.layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $ownerLayer, [JR]::i32(-$diff), 0, $partialPositionList)
            if ((-not $dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                $x = [JR]::i32($unitLayer.getXP_0() - $diff)
                $y = $ownerLayer.getYP_0()
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $ownerLayer.getWidth_0())
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $ownerLayer.getHeight_0())
                $ownerLayer.setPosition_3($x, $y, $ownerLayer.getZP_0())
            }
            $this.layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $unitLayer, $diff, 0, $partialPositionList)
            if ((-not $dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                $x = [JR]::i32($unitLayer.getXP_0() + $diff)
                $y = $unitLayer.getYP_0()
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $unitLayer.getWidth_0())
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $unitLayer.getHeight_0())
                $unitLayer.setPosition_3($x, $y, $unitLayer.getZP_0())
            }
        }
        if ((($ownerLayer.getYP_0() -lt $unitLayer.getYP_0()) -and ($ownerLayer.getY2_0() -gt $unitLayer.getYP_0()))) {
            $diff = [JR]::i32($ownerLayer.getHeight_0() + 1)
            $this.layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $ownerLayer, 0, [JR]::i32(-$diff), $partialPositionList)
            if ((-not $dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                $x = $ownerLayer.getXP_0()
                $y = [JR]::i32($unitLayer.getYP_0() - $diff)
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $ownerLayer.getWidth_0())
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $ownerLayer.getHeight_0())
                $ownerLayer.setPosition_3($x, $y, $ownerLayer.getZP_0())
            }
            $this.layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $unitLayer, 0, $diff, $partialPositionList)
            if ((-not $dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                $x = $unitLayer.getXP_0()
                $y = [JR]::i32($unitLayer.getYP_0() + $diff)
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $unitLayer.getWidth_0())
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $unitLayer.getHeight_0())
                $unitLayer.setPosition_3($x, $y, $unitLayer.getZP_0())
            }
        }
    }
}

class CollidableUnitBehavior_SimpleSteeringVisitor : SteeringVisitor {

    [void] initFields_CollidableUnitBehavior_SimpleSteeringVisitor() {
    }

    [object] jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0() {
        $this.jinit_SteeringVisitor_0()
        $this.initFields_CollidableUnitBehavior_SimpleSteeringVisitor()
        return $this
    }
        [object] visit_1($anyType) {
            $logUtil = [LogUtil]::getInstance_0()
            try {
                $ownerLayer = $anyType
                if (($this.getList_0().size_0() -gt 0)) {
                    $allbinaryLayer = $this.getList_0().get_1(0)
                    $clear = $this.steer_2($ownerLayer, $allbinaryLayer)
                    if ($clear) {
                        $this.getList_0().clear_0()
                        return [NullUtil]::getInstance_0().NULL_OBJECT
                    }
                    return [BooleanFactory]::getInstance_0().TRUE
                }
                return [NullUtil]::getInstance_0().NULL_OBJECT
            } catch {
                $jcaughtN86934 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN86934, [Exception])) {
                    $e = $jcaughtN86934
                $commonStrings = [CommonStrings]::getInstance_0()
                $logUtil.put_4($commonStrings.EXCEPTION, $this, 'visit', $e)
                return [NullUtil]::getInstance_0().NULL_OBJECT
                } else {
                    throw $jcaughtN86934
                }
            }
            return $null
        }
}


