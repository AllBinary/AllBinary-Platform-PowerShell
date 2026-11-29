# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

class SimulatedBuildingPropertiesFactory : BuildingPropertiesFactory {
    static [object] $instanceC = $null

    static SimulatedBuildingPropertiesFactory() {
        [SimulatedBuildingPropertiesFactory]::instanceC = [SimulatedBuildingPropertiesFactory]::new().jinit_SimulatedBuildingPropertiesFactory_0()
    }

    [void] initFields_SimulatedBuildingPropertiesFactory() {
    }

    [object] jinit_SimulatedBuildingPropertiesFactory_0() {
        $this.jinit_BuildingPropertiesFactory_0()
        $this.initFields_SimulatedBuildingPropertiesFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [SimulatedBuildingPropertiesFactory]::instanceC
        return $null
    }
    [object] getEfficiencyPerLevel_1($buildingLayer) {
        return 0
        return $null
    }
    [object] getDamageFloaters_1($buildingLayer) {
        $damageFloaters = [DamageFloaters]::getInstance_0()
        $this.damageFloatersPaintableInterface = $damageFloaters
        return $damageFloaters
        return $null
    }
    [object] getHealthBar_1($buildingLayer) {
        return [NullPaintable]::getInstance_0()
        return $null
    }
    [object] getHashtable_0() {
        return [StdUtil]::getInstance_0().NULL_TABLE
        return $null
    }
    [object] getTrackingEvent_1($buildingLayer) {
        return [TrackingEvent]::new().jinit_TrackingEvent_1([TrackingEventHandler]::getInstance_0())
        return $null
    }
}


