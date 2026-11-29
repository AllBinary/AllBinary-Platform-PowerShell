# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

class GeographicMapTopViewGameLayerBehavior2 : GeographicMapTopViewLayerBehavior {
    [object] $gravityUtil = $null
    [object] $geographicMapBehavior = $null
    [object] $autoStepBlocks = $false
    [object] $offsetY = 0
    [object] $previousGeographicMapCellPosition = $null

    [void] initFields_GeographicMapTopViewGameLayerBehavior2() {
        $this.gravityUtil = [GravityUtil]::getInstance_0()
        $this.geographicMapBehavior = [MultiGeographicMapBehavior]::new().jinit_MultiGeographicMapBehavior_0()
        $this.previousGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    [object] jinit_GeographicMapTopViewGameLayerBehavior2_3($maxGravityActionIndex_l, $autoStepBlocks_l, $offsetY_l) {
        $this.jinit_GeographicMapTopViewLayerBehavior_1($maxGravityActionIndex_l)
        $this.initFields_GeographicMapTopViewGameLayerBehavior2()
        $this.autoStepBlocks = $autoStepBlocks_l
        $this.offsetY = $offsetY_l
        return $this
    }
    [void] gravity_4($velocityProperties, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) {
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $this.geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition)
            $hasSolidBlock = $this.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
            if ((-not $hasSolidBlock)) {
                $this.gravityUtil.process_2($velocityProperties, $this.gravityUtil.GAME_GRAVITY_VELOCITY)
                $velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
                $this.gravity_0()
            } else {
            }
        }
    }
    [object] getPositionTopLeft_4($geographicMapInterfaceArray, $layer, $x, $y) {
        $xCellPosition = [JR]::i32($layer.getXP_0() + [JR]::i32(-$x))
        $yCellPosition = [JR]::i32($layer.getYP_0() + [JR]::i32(-$y))
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getPositionTopRight_4($geographicMapInterfaceArray, $layer, $x, $y) {
        $xCellPosition = [JR]::i32([JR]::i32($layer.getXP_0() + [JR]::i32(-$x)) + $layer.getWidth_0())
        $yCellPosition = [JR]::i32($layer.getYP_0() + [JR]::i32(-$y))
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getPositionBottomLeft_4($geographicMapInterfaceArray, $layer, $x, $y) {
        $xCellPosition = [JR]::i32($layer.getXP_0() + [JR]::i32(-$x))
        $yCellPosition = [JR]::i32([JR]::i32($layer.getYP_0() + [JR]::i32(-$y)) + $layer.getHeight_0())
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getPositionBottomRight_4($geographicMapInterfaceArray, $layer, $x, $y) {
        $xCellPosition = [JR]::i32([JR]::i32($layer.getXP_0() + [JR]::i32(-$x)) + $layer.getWidth_0())
        $yCellPosition = [JR]::i32([JR]::i32($layer.getYP_0() + [JR]::i32(-$y)) + $layer.getHeight_0())
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getLeftPosition_2($geographicMapInterfaceArray, $layer) {
        $xCellPosition = $layer.getXP_0()
        $yCellPosition = [JR]::i32($layer.getYP_0() + $layer.getHeight_0())
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getRightPosition_2($geographicMapInterfaceArray, $layer) {
        $xCellPosition = [JR]::i32($layer.getXP_0() + $layer.getWidth_0())
        $yCellPosition = [JR]::i32($layer.getYP_0() + $layer.getHeight_0())
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition)
        return $null
    }
    [object] getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) {
        $geographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        $topLeftGeographicMapCellPosition = $this.getPositionTopLeft_4($geographicMapInterfaceArray, $layer, $x, $y)
        $geographicMapCellPosition = $this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topLeftGeographicMapCellPosition, $velocityProperties, $layer)
        if (([JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        $topRightGeographicMapCellPosition = $this.getPositionTopRight_4($geographicMapInterfaceArray, $layer, $x, $y)
        $geographicMapCellPosition = $this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topRightGeographicMapCellPosition, $velocityProperties, $layer)
        if (([JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        $bottomLeftGeographicMapCellPosition = $this.getPositionBottomLeft_4($geographicMapInterfaceArray, $layer, $x, $y)
        $geographicMapCellPosition = $this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomLeftGeographicMapCellPosition, $velocityProperties, $layer)
        if (([JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        }
        $bottomRightGeographicMapCellPosition = $this.getPositionBottomRight_4($geographicMapInterfaceArray, $layer, $x, $y)
        $geographicMapCellPosition = $this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomRightGeographicMapCellPosition, $velocityProperties, $layer)
        if (([JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
        } else {
        }
        return $geographicMapCellPosition
        return $null
    }
    [object] getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer) {
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapCellPosition
            $tiledLayer = $geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0()
            if ((((($possibleStepGeographicMapCellPosition.getColumn_0() -gt 0) -and ($possibleStepGeographicMapCellPosition.getRow_0() -gt 0)) -and ($possibleStepGeographicMapCellPosition.getColumn_0() -lt $tiledLayer.getColumns_0())) -and ($possibleStepGeographicMapCellPosition.getRow_0() -lt $tiledLayer.getRows_0()))) {
                $this.geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition)
                $hasSolidBlock = $this.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
                $hasOffMap = $this.isOffMap_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
                if (($hasSolidBlock -or $hasOffMap)) {
                    $this.previousGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                } else {
                    $this.previousGeographicMapCellPosition = $possibleStepGeographicMapCellPosition
                    return $possibleStepGeographicMapCellPosition
                }
            }
        } else {
        }
        $this.previousGeographicMapCellPosition = [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return $null
    }
    [void] moveAndLand_7($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y) {
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $topViewCharacterInterface = ($layer)
            $topViewCharacterInterface.terrainMove_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $x, $y)
        } else {
        }
    }
    [object] move_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) {
        $geographicMapCellPosition = $this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y)
        $this.moveAndLand_7($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y)
        if (([JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] left_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) {
        $geographicMapCellPosition = $this.getLeftPosition_2($geographicMapInterfaceArray, $layer)
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2($geographicMapCellPosition.getColumn_0(), [JR]::i32($geographicMapCellPosition.getRow_0() - 1))
            $this.geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition)
            $hasSolidBlock = $this.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
            if ($hasSolidBlock) {
                if ($this.autoStepBlocks) {
                    $topViewCharacterInterface = ($layer)
                    $topViewCharacterInterface.leftp_0()
                } else {
                    $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                }
            } else {
                $topViewCharacterInterface = ($layer)
                $topViewCharacterInterface.leftp_0()
            }
        }
    }
    [void] right_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) {
        $geographicMapCellPosition = $this.getRightPosition_2($geographicMapInterfaceArray, $layer)
        if ((-not [JR]::eq($geographicMapCellPosition, [SimpleGeographicMapCellPositionFactory]::NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2($geographicMapCellPosition.getColumn_0(), [JR]::i32($geographicMapCellPosition.getRow_0() - 1))
            $this.geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition)
            $hasSolidBlock = $this.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray)
            if ($hasSolidBlock) {
                if ($this.autoStepBlocks) {
                    $topViewCharacterInterface = ($layer)
                    $topViewCharacterInterface.rightp_0()
                } else {
                    $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                }
            } else {
                $topViewCharacterInterface = ($layer)
                $topViewCharacterInterface.rightp_0()
            }
        }
    }
}


