# Generated Code Do Not Modify
# package org.allbinary.game.init

class GameInitializationUtil : JObject {
    [object] $EVENT = $null
    static [object] $instance = $null

    static GameInitializationUtil() {
        [GameInitializationUtil]::instance = [GameInitializationUtil]::new().jinit_GameInitializationUtil_0()
    }

    [void] initFields_GameInitializationUtil() {
        $this.EVENT = [GameInitializedEvent]::new().jinit_GameInitializedEvent_1($this)
    }

    [object] jinit_GameInitializationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInitializationUtil()
        return $this
    }
    [void] initDemo_3($abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface) {
        $mainFeatureFactory = [MainFeatureFactory]::getInstance_0()
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1($mainFeatureFactory.STATIC)) {
            $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface.getInstance_0()
            $features = [Features]::getInstance_0()
            if ($features.isFeature_1($mainFeatureFactory.LOAD_ALL)) {
                $this.initGame_3($abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface)
            } elseif ($features.isFeature_1($mainFeatureFactory.LOAD_ONDEMAND)) {
                $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
                $gameInitializationInterface.init_3($abeClientInformation, $canvas.getCustomCommandListener_0(), $resourceLoadingLevelFactory.LOAD_EARLY.getLevel_0())
                $this.EVENT.setResourceLoadingLevel_1($resourceLoadingLevelFactory.LOAD_EARLY)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Loading Feature Available'))
            }
            [GameInitializedEventHandler]::getInstance_0().fireEvent_1($this.EVENT)
        }
    }
    [void] initGame_3($abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface) {
        if ([ChangedGameFeatureListener]::getInstance_0().isChangedFeature_1([MainFeatureFactory]::getInstance_0().STATIC)) {
            $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface.getInstance_0()
            $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
            $gameInitializationInterface.init_3($abeClientInformation, $canvas.getCustomCommandListener_0(), $resourceLoadingLevelFactory.LOAD_ALL.getLevel_0())
            $this.EVENT.setResourceLoadingLevel_1($resourceLoadingLevelFactory.LOAD_ALL)
            [GameInitializedEventHandler]::getInstance_0().fireEvent_1($this.EVENT)
            [ChangedGameFeatureListener]::getInstance_0().remove_1([MainFeatureFactory]::getInstance_0().STATIC)
        }
    }
    static [object] getInstance_0() {
        return [GameInitializationUtil]::instance
        return $null
    }
}


