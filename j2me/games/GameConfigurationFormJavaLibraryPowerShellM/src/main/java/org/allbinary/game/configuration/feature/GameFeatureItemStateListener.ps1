# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureItemStateListener : JObject {
    static [string] $jinterfaces = ' ItemStateListener '
    [object] $logUtil = $null
    [object] $gameOptionsForm = $null
    static [object] $toggleList = $null

    static GameFeatureItemStateListener() {
        [GameFeatureItemStateListener]::toggleList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [void] initFields_GameFeatureItemStateListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GameFeatureItemStateListener_1($gameOptionsForm_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureItemStateListener()
        $this.gameOptionsForm = $gameOptionsForm_l
        $gameFeatureFactory = [GameFeatureFactory]::getInstance_0()
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.DAMAGE_FLOATERS)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.DROPPED_ITEMS)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.HEALTH_BARS)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.SOUND)
        [GameFeatureItemStateListener]::add_1($gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
        return $this
    }
    static [void] add_1($gameFeature) {
        if ((-not [GameFeatureItemStateListener]::toggleList.contains_1($gameFeature))) {
            [GameFeatureItemStateListener]::toggleList.add_1($gameFeature)
        }
    }
    [void] itemStateChanged_1($item) {
        try {
            $itemLabel = $item.getLabel_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().ITEM_LABEL).append_1($itemLabel).toString_0(), $this, 'itemStateChanged')
            if ([JR]::instanceOf($item, [GameConfigurationGauge])) {
                [GameConfigurationUtil]::getInstance_0().change_2($this.gameOptionsForm, $item)
            } elseif ([JR]::instanceOf($item, [ChoiceGroup])) {
                $gameFeatureUtil = [GameFeatureUtil]::getInstance_0()
                if ($gameFeatureUtil.isExclusive_1($itemLabel)) {
                    $gameFeatureUtil.updateExclusiveForChoiceGroup_1($item)
                } else {
                    $gameFeatureUtil.updateMultiple_1($item)
                }
            }
        } catch {
            $jcaughtN80206 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80206, [Exception])) {
                $e = $jcaughtN80206
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'itemStateChanged', $e)
            } else {
                throw $jcaughtN80206
            }
        }
    }
}


