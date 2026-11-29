# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources

class OnDemandLoader : JObject {
    [object] $onDemandResourcesFactory = $null
    [object] $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = $null
    [object] $resourceAnimationInterfaceFactoryInterfaceFactory = $null

    [void] initFields_OnDemandLoader() {
    }
    [object] jinit_OnDemandLoader_3($onDemandResourcesFactory_l, $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_l, $resourceAnimationInterfaceFactoryInterfaceFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_OnDemandLoader()
        $this.onDemandResourcesFactory = $onDemandResourcesFactory_l
        $this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_l
        $this.resourceAnimationInterfaceFactoryInterfaceFactory = $resourceAnimationInterfaceFactoryInterfaceFactory_l
        return $this
    }
    [void] init_3($imageCache, $level, $loadingString) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if ([Features]::getInstance_0().isFeature_1([MainFeatureFactory]::getInstance_0().LOAD_ALL)) {
            if ($this.resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized_0()) {
                return
            }
            $this.initAll_2($imageCache, $loadingString)
        } elseif (($level -ne $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0())) {
            $layerPlacementInterfaceBasicArrayListFactoryInterface = $this.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance_1($level)
            $this.initLevel_4($layerPlacementInterfaceBasicArrayListFactoryInterface, $imageCache, $level, $loadingString)
        }
    }
    [void] initAll_2($imageCache, $loadingString) {
        $index = 0
        $portion = 120
        $onDemandResources = $null
        $onDemandIndex = $this.onDemandResourcesFactory.size_0()
        for (; ((--$onDemandIndex) -ge 0); ) {
            $onDemandResources = $this.onDemandResourcesFactory.remove_1($onDemandIndex)
            if ((-not [JR]::eq($onDemandResources, [OnDemandResources]::NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources.initAt_5($imageCache, $this.resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index)
            }
        }
    }
    [void] initLevel_4($layerPlacementInterfaceBasicArrayListFactoryInterface, $imageCache, $level, $loadingString) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $portion = 120
        $index = 0
        $onDemandArray = $layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources_0()
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($commonStrings.START).appendint_1($onDemandArray.Length).toString_0(), $this, 'initLevel')
        $onDemandResources = $null
        $onDemandIndex = $onDemandArray.Length
        for (; ((--$onDemandIndex) -ge 0); ) {
            $onDemandResources = $this.onDemandResourcesFactory.remove_1($onDemandArray[$onDemandIndex])
            if ((-not [JR]::eq($onDemandResources, [OnDemandResources]::NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources.initAt_5($imageCache, $this.resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index)
            }
        }
    }
}


