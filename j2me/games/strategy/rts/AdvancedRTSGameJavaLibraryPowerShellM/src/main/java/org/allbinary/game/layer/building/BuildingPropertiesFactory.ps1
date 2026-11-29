# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

class BuildingPropertiesFactory : JObject {
    [object] $damageFloatersPaintableInterface = $null
    static [object] $instance = $null

    static BuildingPropertiesFactory() {
        [BuildingPropertiesFactory]::instance = [BuildingPropertiesFactory]::new().jinit_BuildingPropertiesFactory_0()
    }

    [void] initFields_BuildingPropertiesFactory() {
        $this.damageFloatersPaintableInterface = [NullPaintable]::getInstance_0()
    }

    [object] jinit_BuildingPropertiesFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BuildingPropertiesFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [BuildingPropertiesFactory]::instance
        return $null
    }
    [object] getEfficiencyPerLevel_1($buildingLayer) {
        return [JR]::i32([JR]::idiv(10000, $buildingLayer.getMaxLevel_0()) + (10000 % $buildingLayer.getMaxLevel_0()))
        return $null
    }
    [object] getDamageFloaters_1($buildingLayer) {
        $damageFloaters = [DamageFloaters]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().DAMAGE_FLOATERS)) {
            $damageFloaters = [PtsDamageFloaters]::new().jinit_PtsDamageFloaters_1($buildingLayer)
            $this.damageFloatersPaintableInterface = $damageFloaters
        } else {
            $damageFloaters = [DamageFloaters]::new().jinit_DamageFloaters_0()
        }
        return $damageFloaters
        return $null
    }
    [object] getHealthBar_1($buildingLayer) {
        $healthBar = [NullPaintable]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1([GameFeatureFactory]::getInstance_0().HEALTH_BARS)) {
            $healthBar = [HealthBar]::new().jinit_HealthBar_4($buildingLayer, $buildingLayer.getHealthInterface_0(), [HealthBarTwodAnimation]::new().jinit_HealthBarTwodAnimation_2($buildingLayer, [BasicHudFactory]::getInstance_0().BOTTOMLEFT), [JR]::i32(-1))
        }
        return $healthBar
        return $null
    }
    [object] getHashtable_0() {
        return [StdUtil]::getInstance_0().createHashtable_0()
        return $null
    }
    [object] getTrackingEvent_1($buildingLayer) {
        return [TrackingEvent]::new().jinit_TrackingEvent_1($buildingLayer)
        return $null
    }
}


