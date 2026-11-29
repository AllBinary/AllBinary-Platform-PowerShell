# Generated Code Do Not Modify
# package org.allbinary.game

class GameInfoCopyFactory : JObject {

    [void] initFields_GameInfoCopyFactory() {
    }

    [object] jinit_GameInfoCopyFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameInfoCopyFactory()
        return $this
    }
    static [object] getInstanceMaxLevel_2($gameInfo, $maxLevel) {
        return [GameInfo]::new().jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), $gameInfo.getPlayerType_0(), $maxLevel, $gameInfo.getCurrentLevel_0())
        return $null
    }
    static [object] getInstance_1($gameInfo) {
        return [GameInfo]::new().jinit_GameInfo_5($gameInfo.getGameType_0(), $gameInfo.getGameMode_0(), $gameInfo.getPlayerType_0(), $gameInfo.getHighestLevel_0(), $gameInfo.getCurrentLevel_0())
        return $null
    }
}


