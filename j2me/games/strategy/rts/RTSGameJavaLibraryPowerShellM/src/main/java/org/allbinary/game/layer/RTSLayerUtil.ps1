# Generated Code Do Not Modify
# package org.allbinary.game.layer

class RTSLayerUtil : JObject {
    [object] $logUtil = $null
    [object] $groupCommonFactory = $null
    [object] $MAX_RELOAD_TIME = 0L
    static [object] $instance = $null

    static RTSLayerUtil() {
        [RTSLayerUtil]::instance = [RTSLayerUtil]::new().jinit_RTSLayerUtil_0()
    }

    [void] initFields_RTSLayerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $this.MAX_RELOAD_TIME = [JR]::ldiv([long]([JInteger]::MAX_VALUE), 100000L)
    }

    [object] jinit_RTSLayerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_RTSLayerUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [RTSLayerUtil]::instance
        return $null
    }
    [object] createWeaponProperties_3($weaponProperties, $currentLevel, $lastLevel) {
        $reloadTime = $weaponProperties.getReloadTime_0()
        if (($lastLevel -gt $currentLevel)) {
            $reloadTime = [JR]::i64($reloadTime + 50L)
        } elseif (($lastLevel -lt $currentLevel)) {
            $reloadTime = [JR]::i64($reloadTime - 50L)
        }
        $newWeaponProperties = [WeaponProperties]::new().jinit_WeaponProperties_5($reloadTime, $weaponProperties.getTargetingTime_0(), $weaponProperties.getSpeed_0().getUnscaled_0(), [JR]::imul([JR]::idiv($weaponProperties.getDamage_0(), $lastLevel), $currentLevel), $weaponProperties.getDissipation_0())
        return $newWeaponProperties
        return $null
    }
    [void] downgrade_1($rtsLayer) {
        $rtsLayer.setLevel_1([JR]::i32($rtsLayer.getLevel_0() - 1))
        $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $partInterface = $null
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $partInterface = $partInterfaceArray[$index]
            $partInterface.setWeaponProperties_1($this.createWeaponProperties_3($partInterface.getWeaponProperties_0(), $rtsLayer.getLevel_0(), [JR]::i32($rtsLayer.getLevel_0() + 1)))
        }
        $rtsLayer.select_0()
    }
    [void] upgrade_1($rtsLayer) {
        $rtsLayer.setLevel_1([JR]::i32($rtsLayer.getLevel_0() + 1))
        $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $partInterface = $null
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $partInterface = $partInterfaceArray[$index]
            $partInterface.setWeaponProperties_1($this.createWeaponProperties_3($partInterface.getWeaponProperties_0(), $rtsLayer.getLevel_0(), [JR]::i32($rtsLayer.getLevel_0() - 1)))
        }
        $rtsLayer.select_0()
    }
    [object] getCostExponential_1($cost) {
        return ([JR]::ldiv(([JR]::lmul([JR]::lmul($cost, $cost), $cost)), ([JR]::lmul($cost, 1000L))))
        return $null
    }
    [object] getWeaponPropertiesCost_1($weaponProperties) {
        $cost = ([JR]::i64([long]([JR]::i32($weaponProperties.getDamage_0() + $weaponProperties.getRange_0())) + (([long]([JR]::ldiv($this.MAX_RELOAD_TIME, $weaponProperties.getReloadTime_0())) -shr 1))))
        $cost = $this.getCostExponential_1($cost)
        return [JR]::i32($cost)
        return $null
    }
    [object] getCost_1($rtsLayer) {
        $total = 0
        $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $partInterface = $null
        $weaponProperties = $null
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $partInterface = $partInterfaceArray[$index]
            $weaponProperties = $partInterface.getWeaponProperties_0()
            $total = [JR]::i32($total + $this.getWeaponPropertiesCost_1($weaponProperties))
        }
        return $total
        return $null
    }
    [object] getDowngradeCost_1($rtsLayer) {
        $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $downgradeCost = 0
        $partInterface = $null
        $weaponProperties = $null
        $downgradeWeaponCost = 0
        $currentWeaponCost = 0
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $partInterface = $partInterfaceArray[$index]
            $weaponProperties = $partInterface.getWeaponProperties_0()
            $downgradeWeaponCost = $this.getWeaponPropertiesCost_1($this.createWeaponProperties_3($weaponProperties, [JR]::i32($rtsLayer.getLevel_0() - 1), $rtsLayer.getLevel_0()))
            $currentWeaponCost = $this.getWeaponPropertiesCost_1($weaponProperties)
            $downgradeCost = [JR]::i32($downgradeCost + ([JR]::i32($currentWeaponCost - $downgradeWeaponCost)))
        }
        $downgradeCost = [JR]::idiv([JR]::imul($downgradeCost, 9), 10)
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Total Cost: ').appendint_1($downgradeCost).toString_0(), $this, 'getDowngradeCost')
        return $downgradeCost
        return $null
    }
    [object] getUpgradeCost_1($rtsLayer) {
        $upgradeCost = 0
        $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0()
        $size = $partInterfaceArray.Length
        $partInterface = $null
        $weaponProperties = $null
        $upgradedWeaponCost = 0
        $currentWeaponCost = 0
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $partInterface = $partInterfaceArray[$index]
            $weaponProperties = $partInterface.getWeaponProperties_0()
            $upgradedWeaponCost = $this.getWeaponPropertiesCost_1($this.createWeaponProperties_3($weaponProperties, [JR]::i32($rtsLayer.getLevel_0() + 1), $rtsLayer.getLevel_0()))
            $currentWeaponCost = $this.getWeaponPropertiesCost_1($weaponProperties)
            $upgradeCost = [JR]::i32($upgradeCost + ([JR]::i32($upgradedWeaponCost - $currentWeaponCost)))
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Total Cost: ').appendint_1($upgradeCost).toString_0(), $this, 'getUpgradeCost')
        return $upgradeCost
        return $null
    }
    [void] destroyAndClear_1($list) {
        $rtsLayer = $null
        $index = [JR]::i32($list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $rtsLayer = $list.get_1($index)
            $rtsLayer.setDestroyed_1($true)
        }
        $list.clear_0()
    }
    [object] createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap) {
        $hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $layerManager = [FakeLayerManager]::new().jinit_FakeLayerManager_1([GameInfo]::NONE)
        $layerManager.setGeographicMapInterface_1([object[]]@(,($baseRaceTrackGeographicMap)))
        $hashtable.put_2([AllBinaryGameLayerManager]::ID, $layerManager)
        $hashtable.put_2([DirectionFactory]::getInstance_0().NAME, [DirectionFactory]::getInstance_0().LEFT)
        $hashtable.put_2($this.groupCommonFactory.ID, [BasicGroupFactory]::getInstance_0().NONE_ARRAY)
        return $hashtable
        return $null
    }
}


