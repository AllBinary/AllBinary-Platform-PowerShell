# Generated Code Do Not Modify
# package org.allbinary.game.init

class BaseGameInitialization : JObject {
    static [string] $jinterfaces = ' GameInitializationInterface '
    [object] $resourceInitializationArray = $null
    [object] $portion = 0
    [object] $initialized = $false
    [object] $EARLY_RESOURCES = 0
    [object] $GAME_RESOURCES = 0
    [object] $EARLY_CHANGABLE_RESOURCES = 0
    [object] $GAME_CHANGABLE_RESOURCES = 0
    [object] $gameInitialized = $false
    [object] $allLoaded = $false
    static [object] $NULL_BASE_GAME_INITIALIZATION = $null

    static BaseGameInitialization() {
        [BaseGameInitialization]::NULL_BASE_GAME_INITIALIZATION = [BaseGameInitialization]::new().jinit_BaseGameInitialization_2([object[]]::new(0), 0)
    }

    [void] initFields_BaseGameInitialization() {
        $this.EARLY_RESOURCES = 0
        $this.GAME_RESOURCES = 1
        $this.EARLY_CHANGABLE_RESOURCES = 2
        $this.GAME_CHANGABLE_RESOURCES = 3
    }
    [object] jinit_BaseGameInitialization_2($resourceInitializationArray_l, $portion_l) {
        $this.jinit_JObject_0()
        $this.initFields_BaseGameInitialization()
        $this.resourceInitializationArray = $resourceInitializationArray_l
        $this.portion = $portion_l
        return $this
    }
    [void] initKey_1($portion_l) {
    }
    [void] initKeyMapping_2($abeClientInformation, $portion_l) {
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1([InputFeatureFactory]::getInstance_0().INPUT_MAPPING)) {
            [PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().init_1($abeClientInformation)
            [ProgressCanvasFactory]::getInstance_0().addNormalPortion_2(50, 'Game Keys')
            [ChangedGameFeatureListener]::getInstance_0().remove_1([InputFeatureFactory]::getInstance_0().INPUT_MAPPING)
        }
    }
    [void] init_3($abeClientInformation, $commandListener, $level) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (((-not $this.isInitialized_0()) -and ((($level -eq $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0()) -or ($level -eq $resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0()))))) {
            $localPortion = 40
            if (($level -eq $resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0())) {
                $localPortion = 8
            }
            $this.setInitialized_1($true)
            $this.initKey_1($this.getPortion_0())
            $this.initKeyMapping_2($abeClientInformation, $this.getPortion_0())
            [GameKeyEventFactory]::getInstance_0().init_0()
            $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2($localPortion, 'Game Key Events')
            [BasicTouchInputFactory]::getInstance_0().init_1([PlatformInputMappingFactory]::getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0())
            [CancelTouchButtonInputFactory]::getInstance_0()
            $progressCanvas.addNormalPortion_2($localPortion, 'Touch Input')
            [CompleteMotionGestureInputToGameMotionGestureInput]::getInstance_0().init_0()
            $progressCanvas.addNormalPortion_2($localPortion, 'Motion Input')
            [GameFeatureImageCacheFactory]::init_0()
            $progressCanvas.addNormalPortion_2($localPortion, 'Image Cache')
            $this.resourceInitializationArray[$this.EARLY_RESOURCES].init_0()
        }
    }
    [void] resourceInitialization_1($level) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (($this.resourceAnimationChange_0() -and ($level -eq $resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0()))) {
            $this.clearResources_0()
            $this.resourceInitializationArray[$this.EARLY_CHANGABLE_RESOURCES].init_0()
        }
        if (($this.resourceAnimationChange_0() -and ($level -eq $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0()))) {
            if ($this.allLoaded) {
                $this.clearResources_0()
            }
            if (([FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0().getList_0().size_0() -eq 0)) {
                $this.resourceInitializationArray[$this.EARLY_CHANGABLE_RESOURCES].init_0()
            }
            $this.resourceInitializationArray[$this.GAME_CHANGABLE_RESOURCES].init_0()
            $this.allLoaded = $true
        }
    }
    [object] resourceAnimationChange_0() {
        $changedGameFeatureListener = [ChangedGameFeatureListener]::getInstance_0()
        $gameConfigurationCentral = [GameConfigurationCentral]::getInstance_0()
        if ($changedGameFeatureListener.isChangedGameConfiguration_1($gameConfigurationCentral.SCALE)) {
            return $true
        }
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1([MainFeatureFactory]::getInstance_0().STATIC)) {
            return $true
        }
        return $false
        return $null
    }
    [void] clearResources_0() {
        $this.allLoaded = $false
        [GameFeatureImageCacheFactory]::releaseAll_0()
        $featuredAnimationInterfaceFactoryInterfaceFactory = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::getInstance_0()
        $featuredAnimationInterfaceFactoryInterfaceFactory.clear_0()
        [FeaturedResourceRelativeRelationshipFactory]::getInstance_0().clear_0()
    }
    [void] setGameInitialized_1($gameInitialized_l) {
        $this.gameInitialized = $gameInitialized_l
    }
    [object] isGameInitialized_0() {
        return $this.gameInitialized
        return $null
    }
    [object] getPortion_0() {
        return $this.portion
        return $null
    }
    [void] setInitialized_1($initialized_l) {
        $this.initialized = $initialized_l
    }
    [object] isInitialized_0() {
        return $this.initialized
        return $null
    }
}


