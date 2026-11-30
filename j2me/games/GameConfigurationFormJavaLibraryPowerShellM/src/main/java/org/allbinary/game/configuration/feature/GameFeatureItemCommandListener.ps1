# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature

class GameFeatureItemCommandListener : JObject {
    static [string] $jinterfaces = ' ItemCommandListener '
    [object] $logUtil = $null
    [object] $gameOptionsForm = $null

    [void] initFields_GameFeatureItemCommandListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GameFeatureItemCommandListener_1($gameOptionsForm_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameFeatureItemCommandListener()
        $this.gameOptionsForm = $gameOptionsForm_l
        return $this
    }
    [void] commandAction_2($command, $item) {
        try {
            $itemLabel = $item.getLabel_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().ITEM_LABEL).append_1($itemLabel).toString_0(), $this, [MidletStrings]::getInstance_0().COMMAND_ACTION)
            if ([JR]::instanceOf($item, [GameConfigurationGauge])) {
                [GameConfigurationUtil]::getInstance_0().change_2($this.gameOptionsForm, $item)
            }
        } catch {
            $jcaughtN68860 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68860, [Exception])) {
                $e = $jcaughtN68860
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, [MidletStrings]::getInstance_0().COMMAND_ACTION, $e)
            } else {
                throw $jcaughtN68860
            }
        }
    }
}


