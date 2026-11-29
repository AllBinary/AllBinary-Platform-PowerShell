# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class InGameFeatures : Init {

    [void] initFields_InGameFeatures() {
    }

    [object] jinit_InGameFeatures_0() {
        $this.jinit_Init_0()
        $this.initFields_InGameFeatures()
        return $this
    }
    [void] init_0() {
        $LABEL = 'Screen Buttons'
        $orientationData = [OrientationData]::getInstance_0()
        $exclusiveOrientationSensorVector = [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0().get_1($orientationData.ORIENTATION_SENSOR_INPUT)
        $inGameFeatureChoiceGroups = [InGameFeatureChoiceGroups]::getExclusiveInstance_0()
        if ((-not [JR]::isNull($exclusiveOrientationSensorVector))) {
            $inGameExclusiveOrientationSensorVectorCanBeNull = $inGameFeatureChoiceGroups.get_0().get_1($orientationData.ORIENTATION_SENSOR_INPUT)
            if (([JR]::isNull($inGameExclusiveOrientationSensorVectorCanBeNull))) {
                $this.addToInGameMenu_0()
            } else {
                $inGameExclusiveOrientationSensorVector = $inGameExclusiveOrientationSensorVectorCanBeNull
                if (($inGameExclusiveOrientationSensorVector.size_0() -eq 0)) {
                    $this.addToInGameMenu_0()
                }
            }
        }
        $features = [Features]::getInstance_0()
        if ((($features.isFeature_1([TouchFeatureFactory]::getInstance_0().SHOW_SCREEN_BUTTONS) -or $features.isFeature_1([TouchFeatureFactory]::getInstance_0().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) -or $features.isFeature_1([TouchFeatureFactory]::getInstance_0().HIDE_SCREEN_BUTTONS))) {
            $exclusiveScreenButtonsVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $touchFeatureFactory = [TouchFeatureFactory]::getInstance_0()
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.SHOW_SCREEN_BUTTONS)
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.HIDE_SCREEN_BUTTONS)
            $inGameFeatureChoiceGroups.add_2($LABEL, $exclusiveScreenButtonsVector)
        }
    }
    [void] addToInGameMenu_0() {
        $orientationData = [OrientationData]::getInstance_0()
        $inGameExclusiveOrientationSensorVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $inGameExclusiveOrientationSensorVector.add_1([SensorFeatureFactory]::getInstance_0().ORIENTATION_SENSORS)
        $inGameExclusiveOrientationSensorVector.add_1([SensorFeatureFactory]::getInstance_0().NO_ORIENTATION)
        [InGameFeatureChoiceGroups]::getExclusiveInstance_0().add_2($orientationData.ORIENTATION_SENSOR_INPUT, $inGameExclusiveOrientationSensorVector)
    }
    [object] isAny_0() {
        $features = [Features]::getInstance_0()
        $touchFeatureFactory = [TouchFeatureFactory]::getInstance_0()
        if ((($features.isFeature_1($touchFeatureFactory.SHOW_SCREEN_BUTTONS) -or $features.isFeature_1($touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) -or $features.isFeature_1($touchFeatureFactory.HIDE_SCREEN_BUTTONS))) {
            return $true
        }
        $exclusiveOrientationSensorVector = [GameFeatureChoiceGroups]::getExclusiveInstance_0().get_0().get_1([OrientationData]::getInstance_0().ORIENTATION_SENSOR_INPUT)
        if ((-not [JR]::isNull($exclusiveOrientationSensorVector))) {
            return $true
        }
        return $false
        return $null
    }
}


