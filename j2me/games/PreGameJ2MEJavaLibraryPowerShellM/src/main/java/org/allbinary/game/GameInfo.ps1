# Generated Code Do Not Modify
# package org.allbinary.game

class GameInfo : JObject {
    [object] $logUtil = $null
    [object] $gameInfoData = $null
    [object] $gameType = $null
    [object] $gameMode = $null
    [object] $playerType = $null
    [object] $highestLevel = 0
    [object] $currentLevel = 0
    [object] $NEW_LEVEL = $null
    [object] $SET_CURRENT_LEVEL = $null
    [object] $NEXT_GAME_LEVEL = $null
    static [object] $NONE = $null
    static [object] $LEVEL_NAME = 'LEVEL'

    static GameInfo() {
        [GameInfo]::NONE = [GameInfo]::new().jinit_GameInfo_5([GameTypeFactory]::getInstance_0().NONE, [GameMode]::NONE, [PlayerTypesFactory]::getInstance_0().PLAYER_TYPE_ONE, [JR]::i32(-1), [JR]::i32(-1))
    }

    [void] initFields_GameInfo() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.gameInfoData = [GameInfoData]::getInstance_0()
        $this.NEW_LEVEL = 'New Level: '
        $this.SET_CURRENT_LEVEL = 'setCurrentLevel'
        $this.NEXT_GAME_LEVEL = 'nextGameLevel'
    }
    [object] jinit_GameInfo_5($gameType_l, $gameMode_l, $playerType_l, $highestLevel_l, $currentLevel_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameInfo()
        $this.gameType = $gameType_l
        $this.gameMode = $gameMode_l
        $this.setHighestLevel_1($highestLevel_l)
        $this.currentLevel = $currentLevel_l
        $this.playerType = $playerType_l
        return $this
    }
    [object] getGameType_0() {
        return $this.gameType
        return $null
    }
    [object] getGameMode_0() {
        return $this.gameMode
        return $null
    }
    [object] getPlayerType_0() {
        return $this.playerType
        return $null
    }
    [object] getHighestLevel_0() {
        return $this.highestLevel
        return $null
    }
    [void] setHighestLevel_1($highestLevel_l) {
        $this.highestLevel = $highestLevel_l
    }
    [object] getCurrentLevel_0() {
        return $this.currentLevel
        return $null
    }
    [void] setCurrentLevel_1($currentLevel_l) {
        $this.currentLevel = $currentLevel_l
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.NEW_LEVEL).appendint_1($this.getCurrentLevel_0()).toString_0(), $this, $this.SET_CURRENT_LEVEL)
    }
    [void] nextGameLevel_0() {
        if (($this.getCurrentLevel_0() -lt $this.getHighestLevel_0())) {
            $this.currentLevel++
        }
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().NEXT).append_1([CommonSeps]::getInstance_0().SPACE).append_1($this.NEW_LEVEL).appendint_1($this.getCurrentLevel_0()).toString_0(), $this, $this.NEXT_GAME_LEVEL)
    }
    [void] previousGameLevel_0() {
        if (($this.getCurrentLevel_0() -gt 1)) {
            $this.currentLevel--
        }
    }
    [object] isLastLevel_0() {
        if (($this.getCurrentLevel_0() -ge $this.getHighestLevel_0())) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toHashtable_0() {
        $hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $hashtable.put_2($this.gameInfoData.GAME_TYPE, $this.getGameType_0().toString_0())
        $hashtable.put_2($this.gameInfoData.GAME_MODE, $this.gameMode.toString_0())
        $hashtable.put_2($this.gameInfoData.PLAYER_TYPE, $this.playerType.toString_0())
        $hashtable.put_2($this.gameInfoData.HIGHEST_LEVEL, [JInteger]::toString_1($this.getHighestLevel_0()))
        $hashtable.put_2($this.gameInfoData.CURRENT_LEVEL, [JInteger]::toString_1($this.currentLevel))
        return $hashtable
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1($this.gameInfoData.GAME_TYPE)
        $stringBuffer.append_1($commonSeps.EQUALS)
        $stringBuffer.append_1($this.getGameType_0().toString_0())
        $stringBuffer.append_1($commonSeps.COMMA_SEP)
        $stringBuffer.append_1($this.gameInfoData.GAME_MODE)
        $stringBuffer.append_1($commonSeps.EQUALS)
        $stringBuffer.append_1($this.gameMode.toString_0())
        $stringBuffer.append_1($commonSeps.COMMA_SEP)
        $stringBuffer.append_1($this.gameInfoData.PLAYER_TYPE)
        $stringBuffer.append_1($commonSeps.EQUALS)
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.playerType))
        $stringBuffer.append_1($commonSeps.COMMA_SEP)
        $stringBuffer.append_1($this.gameInfoData.HIGHEST_LEVEL)
        $stringBuffer.append_1($commonSeps.EQUALS)
        $stringBuffer.appendint_1($this.getHighestLevel_0())
        $stringBuffer.append_1($commonSeps.COMMA_SEP)
        $stringBuffer.append_1($this.gameInfoData.CURRENT_LEVEL)
        $stringBuffer.append_1($commonSeps.EQUALS)
        $stringBuffer.appendint_1($this.currentLevel)
        return $stringBuffer.toString_0()
        return $null
    }
}


