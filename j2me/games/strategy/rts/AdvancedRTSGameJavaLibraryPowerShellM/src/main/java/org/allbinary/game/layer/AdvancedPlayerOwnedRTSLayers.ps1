# Generated Code Do Not Modify
# package org.allbinary.game.layer

class AdvancedPlayerOwnedRTSLayers : PlayerOwnedRTSLayers {
    [object] $unitsList = $null
    [object] $waypointsList = $null
    [object] $buildingList = $null
    [object] $baseList = $null
    [object] $garrisonList = $null
    [object] $houseList = $null
    [object] $labList = $null
    [object] $factoryList = $null

    [void] initFields_AdvancedPlayerOwnedRTSLayers() {
        $this.unitsList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.waypointsList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.buildingList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.baseList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.garrisonList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.houseList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.labList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.factoryList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_AdvancedPlayerOwnedRTSLayers_0() {
        $this.jinit_PlayerOwnedRTSLayers_0()
        $this.initFields_AdvancedPlayerOwnedRTSLayers()
        return $this
    }
    [void] addUnit_1($rtsLayer) {
        $this.unitsList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addWaypoint_1($rtsLayer) {
        $this.waypointsList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addBase_1($rtsLayer) {
        $this.baseList.add_1($rtsLayer)
        $this.buildingList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addGarrison_1($rtsLayer) {
        $this.garrisonList.add_1($rtsLayer)
        $this.buildingList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addHouse_1($rtsLayer) {
        $this.houseList.add_1($rtsLayer)
        $this.buildingList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addLab_1($rtsLayer) {
        $this.labList.add_1($rtsLayer)
        $this.buildingList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] addFactory_1($rtsLayer) {
        $this.factoryList.add_1($rtsLayer)
        $this.buildingList.add_1($rtsLayer)
        $this.rtsLayerList.add_1($rtsLayer)
    }
    [void] removeUnit_1($gameLayer) {
        $this.unitsList.remove_1($gameLayer)
        $this.rtsLayerList.remove_1($gameLayer)
    }
    [void] removeWaypoint_1($gameLayer) {
        $this.waypointsList.remove_1($gameLayer)
        $this.rtsLayerList.remove_1($gameLayer)
    }
    [object] getUnitsList_0() {
        return $this.unitsList
        return $null
    }
    [object] getWaypointsList_0() {
        return $this.waypointsList
        return $null
    }
    [object] getBaseList_0() {
        return $this.baseList
        return $null
    }
    [object] getGarrisonList_0() {
        return $this.garrisonList
        return $null
    }
    [object] getHouseList_0() {
        return $this.houseList
        return $null
    }
    [object] getLabList_0() {
        return $this.labList
        return $null
    }
    [object] getFactoryList_0() {
        return $this.factoryList
        return $null
    }
    [object] getTotalBuildings_0() {
        return [JR]::i32([JR]::i32([JR]::i32([JR]::i32($this.baseList.size_0() + $this.garrisonList.size_0()) + $this.houseList.size_0()) + $this.labList.size_0()) + $this.factoryList.size_0())
        return $null
    }
    [void] removeBuilding_1($layerInterface) {
        $this.buildingList.add_1($layerInterface)
        if ($this.getBaseList_0().remove_1($layerInterface)) {
            $this.rtsLayerList.remove_1($layerInterface)
        } elseif ($this.getFactoryList_0().remove_1($layerInterface)) {
            $this.rtsLayerList.remove_1($layerInterface)
        } elseif ($this.getGarrisonList_0().remove_1($layerInterface)) {
            $this.rtsLayerList.remove_1($layerInterface)
        } elseif ($this.getLabList_0().remove_1($layerInterface)) {
            $this.rtsLayerList.remove_1($layerInterface)
        } elseif ($this.getHouseList_0().remove_1($layerInterface)) {
            $this.rtsLayerList.remove_1($layerInterface)
        }
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([PlayerOwnedRTSLayers]$this).toString_0())
        $stringBuffer.append_1(' Bases: ')
        $stringBuffer.appendint_1($this.getBaseList_0().size_0())
        $stringBuffer.append_1(' Factory: ')
        $stringBuffer.appendint_1($this.getFactoryList_0().size_0())
        $stringBuffer.append_1(' Garrison: ')
        $stringBuffer.appendint_1($this.getGarrisonList_0().size_0())
        $stringBuffer.append_1(' Labs: ')
        $stringBuffer.appendint_1($this.getLabList_0().size_0())
        $stringBuffer.append_1(' Houses: ')
        $stringBuffer.appendint_1($this.getHouseList_0().size_0())
        $stringBuffer.append_1(' Waypoints: ')
        $stringBuffer.appendint_1($this.getWaypointsList_0().size_0())
        $stringBuffer.append_1(' Units: ')
        $stringBuffer.appendint_1($this.getUnitsList_0().size_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getBuildingList_0() {
        return $this.buildingList
        return $null
    }
}


