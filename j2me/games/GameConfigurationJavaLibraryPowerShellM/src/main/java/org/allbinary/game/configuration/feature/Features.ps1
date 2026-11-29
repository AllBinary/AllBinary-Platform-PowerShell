# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class Features : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $list = $null
    [object] $defaultList = $null
    static [object] $SINGLETON = $null

    static Features() {
        [Features]::SINGLETON = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_Features() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        if (([JR]::eq([Features]::SINGLETON, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [Features]::SINGLETON = [Features]::new().jinit_Features_0()
        }
        return [Features]::SINGLETON
        return $null
    }
    [object] jinit_Features_0() {
        $this.jinit_JObject_0()
        $this.initFields_Features()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.defaultList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.init_0()
        return $this
    }
    [void] addDefault_1($gameFeature) {
        $this.add_1($gameFeature)
        if ((-not $this.defaultList.contains_1($gameFeature))) {
            $this.defaultList.add_1($gameFeature)
        }
    }
    [void] add_1($gameFeature) {
        if ((-not $this.list.contains_1($gameFeature))) {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1($gameFeature.toString_0()).toString_0(), $this, $this.commonStrings.ADD)
            $this.list.add_1($gameFeature)
            [GameFeatureEventHandler]::getInstance_0().fireEvent_1([GameFeatureEvent]::new().jinit_GameFeatureEvent_2($gameFeature, $gameFeature.toString_0()))
        }
    }
    [void] removeDefault_1($gameFeature) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1($gameFeature.toString_0()).toString_0(), $this, 'removeDefault')
        $this.remove_1($gameFeature)
        $this.defaultList.remove_1($gameFeature)
    }
    [void] remove_1($gameFeature) {
        if ($this.list.contains_1($gameFeature)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.REMOVE)
            $this.list.remove_1($gameFeature)
            [GameFeatureEventHandler]::getInstance_0().fireEvent_1([GameFeatureEvent]::new().jinit_GameFeatureEvent_2($gameFeature, $gameFeature.toString_0()))
        }
    }
    [void] init_0() {
        try {
            $gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
            $inputFeatureFactory = [InputFeatureFactory]::getInstance_0()
            $sensorFeatureFactory = [SensorFeatureFactory]::getInstance_0()
            $touchFeatureFactory = [TouchFeatureFactory]::getInstance_0()
            $this.addDefault_1($gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
            $this.addDefault_1($gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
            $this.addDefault_1($gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
            $this.addDefault_1($gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
            $this.addDefault_1($inputFeatureFactory.MULTI_KEY_PRESS)
            $this.addDefault_1($inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            $this.addDefault_1($gameFeatureFactory.SCREEN_SHAKE)
            $this.addDefault_1($gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
            if ($operatingSystemInterface.isOverScan_0()) {
                $this.addDefault_1($sensorFeatureFactory.NO_ORIENTATION)
                $this.addDefault_1($touchFeatureFactory.HIDE_SCREEN_BUTTONS)
            } else {
                $this.addDefault_1($sensorFeatureFactory.ORIENTATION_SENSORS)
                $this.addDefault_1($touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            }
            $this.addDefault_1($touchFeatureFactory.TOUCH_ENABLED)
            $this.addDefault_1([MainFeatureFactory]::getInstance_0().FULL_SCREEN)
            $this.addDefault_1([MainFeatureFactory]::getInstance_0().LOAD_ONDEMAND)
        } catch {
            $jcaughtN71021 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71021, [Exception])) {
                $e = $jcaughtN71021
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            } else {
                throw $jcaughtN71021
            }
        }
    }
    [object] isDefault_1($gameFeature) {
        return $this.defaultList.contains_1($gameFeature)
        return $null
    }
    [object] isFeature_1($gameFeature) {
        return $this.list.contains_1($gameFeature)
        return $null
    }
    [void] toggle_1($gameFeature) {
        if ($this.isFeature_1($gameFeature)) {
            $this.remove_1($gameFeature)
        } else {
            $this.add_1($gameFeature)
        }
    }
}


