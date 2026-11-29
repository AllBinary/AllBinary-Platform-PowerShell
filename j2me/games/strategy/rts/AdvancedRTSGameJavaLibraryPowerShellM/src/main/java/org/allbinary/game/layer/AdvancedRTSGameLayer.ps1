# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AdvancedRTSGameLayer : RTSLayer {
    static [string] $jinterfaces = ' DestroyedEventListenerInterface '
    [object] $shakeListener = $null
    [object] $vibration = $null
    [object] $duration = 0
    [object] $parentLayer = $null
    [object] $waypointBehaviorBase = $null

    [void] initFields_AdvancedRTSGameLayer() {
        $this.parentLayer = [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER
        $this.waypointBehaviorBase = [NullTickable]::getInstance_0()
    }
    static [object] createSimulated_0() {
        $nullAnimationInterfaceFactoryInterface = [NullAnimationFactory]::getFactoryInstance_0()
        $nullIndexedAnimationInterfaceFactoryInterface = [NullIndexedAnimationFactory]::getFactoryInstance_0()
        return [AdvancedRTSGameLayer]::new().jinit_AdvancedRTSGameLayer_18([RemoteInfo]::REMOTE_INFO, [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER, [AdvancedRTSProperties]::createPropertiesSimulated_0(), [GroupFactory]::getInstance_0().NULL_GROUP_ARRAY, [StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING, [Health]::NULL_HEALTH, [NullRTSFormInputFactory]::getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, [NullIndexedAnimationFactory]::getFactoryInstance_0(), [RectangleFactory]::SINGLETON, 0, 0, [TileLayerPositionIntoViewPosition]::new().jinit_TileLayerPositionIntoViewPosition_0())
        return $null
    }
    [object] jinit_AdvancedRTSGameLayer_18($remoteInfo_l, $parentLayer_l, $advancedRTSProperties, $groupInterface_l, $rootName_l, $name, $healthInterface_l, $rtsFormInput_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition) {
        $this.jinit_RTSLayer_16($remoteInfo_l, $groupInterface_l, $rootName_l, $name, $healthInterface_l, $rtsFormInput_l, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition)
        $this.initFields_AdvancedRTSGameLayer()
        $this.setVisible_1($false)
        $this.setWaypointBehavior_1([WaypointBehaviorBase]::new().jinit_WaypointBehaviorBase_0())
        $this.shakeListener = $advancedRTSProperties.shakeListener
        $this.vibration = $advancedRTSProperties.vibration
        $this.duration = $advancedRTSProperties.duration
        $this.setParentLayer_1($parentLayer_l)
        return $this
    }
    [void] updateWaypointBehavior_1($geographicMapInterface) {
        ([RTSLayer]$this).updateWaypointBehavior_1($geographicMapInterface)
        $this.getWaypointBehavior_0().getWaypoint_0().setAllBinaryGameLayerManager_1($this.allBinaryGameLayerManagerP)
    }
    [void] initVisibility_1($rtsPlayerLayerInterface) {
        $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface
        if (($advancedRTSPlayerLayerInterface.isLocalPlayer_0() -or ([JR]::eq($advancedRTSPlayerLayerInterface.getGameType_0(), [GameTypeFactory]::getInstance_0().BOT)))) {
            $this.setVisible_1($true)
        } else {
            $this.setVisible_1($false)
        }
    }
    [void] construct_1($rtsPlayerLayerInterface) {
        ([RTSLayer]$this).construct_1($rtsPlayerLayerInterface)
        $this.initVisibility_1($rtsPlayerLayerInterface)
        [BuildingEventHandler]::getInstance_0().addListenerInterface_1($this.getWaypointBehavior_0().getWaypoint_0())
    }
    [void] setDestroyed_1($destroyed_l) {
        ([RTSLayer]$this).setDestroyed_1($destroyed_l)
        if ($this.isDestroyed_0()) {
            [BuildingEventHandler]::getInstance_0().removeListener_1($this.getWaypointBehavior_0().getWaypoint_0())
            [BuildingEventHandler]::getInstance_0().removeListener_1($this)
            [DestroyedEventHandler]::getInstance_0().addListener_1($this)
            [RTSLayerUtil]::getInstance_0().destroyAndClear_1($this.getWaypointBehavior_0().getOwnedWaypointList_0())
        }
    }
    [object] getParentLayer_0() {
        return $this.parentLayer
        return $null
    }
    [void] setParentLayer_1($parentLayer_l) {
        $this.parentLayer = $parentLayer_l
    }
    [object] getWaypointBehavior_0() {
        return $this.waypointBehaviorBase
        return $null
    }
    [void] setWaypointBehavior_1($unitWaypointHelper) {
        $this.waypointBehaviorBase = $unitWaypointHelper
    }
    [object] getWaypointLogHelper_0() {
        return $this.waypointLogHelperP
        return $null
    }
    [object] getWaypoint2LogHelper_0() {
        return $this.waypoint2LogHelperP
        return $null
    }
    [object] getWaypointRunnableLogHelper_0() {
        return $this.waypointRunnableLogHelperP
        return $null
    }
    [object] shouldAddWaypointFromBuilding_0() {
        if ((-not [JR]::eq($this.parentLayer, [NullPathFindingLayer]::NULL_PATH_FINDING_LAYER))) {
            $parentAdvancedRTSGameLayer = $this.parentLayer
            if ((-not [JR]::eq($parentAdvancedRTSGameLayer.getType_0(), 1))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [object] isWaypointListEmptyOrOnlyTargets_0() {
        if (($this.getType_0() -ne 1)) {
            return $true
        }
        return $false
        return $null
    }
    [object] buildingChase_2($allbinaryLayer, $cellPosition) {
        $geographicMapCellPosition = $this.getCurrentGeographicMapCellPosition_0()
        $buildingDirection = [GeographicMapDirectionUtil]::getInstance_0().getDirectionFromCellPositionToAdjacentCellPosition_2($geographicMapCellPosition, $cellPosition)
        $angleInfo = $this.getRotationAnimationInterface_0().getAngleInfoP_0()
        $angle = [FrameUtil]::getInstance_0().adjustAngleToFrameAngle_1([JR]::i32($angleInfo.getAngle_0() + 90))
        $gameKeyEventFactory = [GameKeyEventFactory]::getInstance_0()
        if (([JR]::eq($buildingDirection, [DirectionFactory]::getInstance_0().UP))) {
            $this.rtsLayer2LogHelper.buildingAbove_1($this)
            if ((($angle -gt 180) -and ($angle -lt 360))) {
                $this.rtsLayer2LogHelper.buildingChaseLeft_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::LEFT))
                if (($angle -le 190)) {
                    return $true
                }
            } else {
                $this.rtsLayer2LogHelper.buildingChaseRight_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::RIGHT))
                if (($angle -ge 170)) {
                    return $true
                }
            }
        } elseif (([JR]::eq($buildingDirection, [DirectionFactory]::getInstance_0().DOWN))) {
            $this.rtsLayer2LogHelper.buildingDown_1($this)
            if ((($angle -gt 180) -and ($angle -lt 360))) {
                $this.rtsLayer2LogHelper.buildingChaseLeft_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::RIGHT))
                if (($angle -gt 315)) {
                    return $true
                }
            } else {
                $this.rtsLayer2LogHelper.buildingChaseRight_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::LEFT))
                if (($angle -lt 45)) {
                    return $true
                }
            }
        } elseif (([JR]::eq($buildingDirection, [DirectionFactory]::getInstance_0().LEFT))) {
            $this.rtsLayer2LogHelper.buildingLeft_0()
            if ((($angle -gt 90) -and ($angle -lt 270))) {
                $this.rtsLayer2LogHelper.buildingChaseDown_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::LEFT))
                if (($angle -lt 135)) {
                    return $true
                }
            } else {
                $this.rtsLayer2LogHelper.buildingChaseUp_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::RIGHT))
                if (($angle -gt 45)) {
                    return $true
                }
            }
        } elseif (([JR]::eq($buildingDirection, [DirectionFactory]::getInstance_0().RIGHT))) {
            $this.rtsLayer2LogHelper.buildingRight_0()
            if ((($angle -gt 90) -and ($angle -lt 270))) {
                $this.rtsLayer2LogHelper.buildingChaseDown_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::RIGHT))
                if (($angle -gt 225)) {
                    return $true
                }
            } else {
                $this.rtsLayer2LogHelper.buildingChaseUp_2($this, $angle)
                $this.getGameKeyEventList_0().add_1($gameKeyEventFactory.getInstanceForKey_2($this, [Canvas]::LEFT))
                if ((($angle -lt 315) -and ($angle -gt 180))) {
                    return $true
                }
            }
        } else {
            return $true
        }
        return $false
        return $null
    }
    [object] getSurroundingGeographicMapCellPositionList_0() {
        $geographicMapCompositeInterface = $this.allBinaryGameLayerManagerP
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        $this.geographicMapCellPositionAreaBase.update_1($geographicMapInterface)
        return $this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
        return $null
    }
    [void] setSelected_1($selected_l) {
        ([RTSLayer]$this).setSelected_1($selected_l)
        if ($this.debug) {
            if ($selected_l) {
                $this.waypointLogHelperP = [WaypointSelectedLogHelper]::getInstance_0()
                $this.waypoint2LogHelperP = [Waypoint2SelectedLogHelper]::getInstance_0()
                $this.waypointRunnableLogHelperP = [WaypointRunnableSelectedLogHelper]::getInstance_0()
            } else {
                $this.waypointLogHelperP = [WaypointLogHelper]::getInstance_0()
                $this.waypoint2LogHelperP = [Waypoint2LogHelper]::getInstance_0()
                $this.waypointRunnableLogHelperP = [WaypointRunnableLogHelper]::getInstance_0()
            }
        }
    }
    [void] onDestroyed_1($destroyedEvent) {
        try {
            $layerInterface = $destroyedEvent.getLayerInterface_0()
            if (([JR]::eq($layerInterface, $this))) {
                [DestroyedEventHandler]::getInstance_0().removeListener_1($this)
                $waypoint = $this.getWaypointBehavior_0().getWaypoint_0()
                $waypoint.reset_0()
            }
        } catch {
            $jcaughtN97728 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN97728, [Exception])) {
                $e = $jcaughtN97728
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onDestroyed', $e)
            } else {
                throw $jcaughtN97728
            }
        }
    }
}


