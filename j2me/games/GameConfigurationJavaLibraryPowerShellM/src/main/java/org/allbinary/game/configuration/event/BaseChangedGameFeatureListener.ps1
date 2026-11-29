# Generated Code Do Not Modify
# package org.allbinary.game.configuration.event

class BaseChangedGameFeatureListener : JObject {
    static [string] $jinterfaces = ' GameFeatureListenerInterface '
    [object] $logUtil = $null
    [object] $gameFeatureUtil = $null
    [object] $list = $null
    [object] $changed = $false

    [void] initFields_BaseChangedGameFeatureListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameFeatureUtil = [GameFeatureUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.changed = $true
    }

    [object] jinit_BaseChangedGameFeatureListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_BaseChangedGameFeatureListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([CommonStrings]::getInstance_0().NOT_IMPLEMENTED, $this)
    }
    [void] onGameFeatureChange_1($gameFeatureEvent) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.gameFeatureUtil.GAME_FEATURE_CHANGED).append_1($gameFeatureEvent.getWhatChanged_0()).toString_0(), $this, $this.gameFeatureUtil.ON_GAME_FEATURE_CHANGE)
        $this.list.add_1($gameFeatureEvent.getGameOption_0())
        $this.setChanged_1($true)
    }
    [void] add_1($gameFeature) {
        $this.list.add_1($gameFeature)
    }
    [void] remove_1($gameFeature) {
        $this.list.remove_1($gameFeature)
    }
    [void] setChanged_1($initialized) {
        $this.changed = $initialized
        if ((-not $this.isChanged_0())) {
            $this.list.clear_0()
        }
    }
    [object] isChangedFeature_1($gameFeature) {
        $isChanged = $this.list.contains_1($gameFeature)
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('GameFeature: ')
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($gameFeature))
        $stringBuffer.append_1(' isFeature: ')
        $stringBuffer.appendboolean_1([Features]::getInstance_0().isFeature_1($gameFeature))
        $stringBuffer.append_1(' isChanged: ')
        $stringBuffer.appendboolean_1($isChanged)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'isChanged')
        return $isChanged
        return $null
    }
    [object] isChanged_0() {
        return $this.changed
        return $null
    }
}


