# Generated Code Do Not Modify
# package org.allbinary.game.score.remote

class RemoteHighScores : HighScores {
    [object] $logUtil = $null
    [object] $enumerationUtil = $null
    [object] $abeClientInformation = $null
    [object] $softwareInformation = $null
    [object] $ascending_0 = $null
    [object] $ASCENDING_9 = $null
    static [object] $hashTable = $null

    static RemoteHighScores() {
        [RemoteHighScores]::hashTable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [void] initFields_RemoteHighScores() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
        $this.ASCENDING_9 = 'ASCENDING'
    }
    [object] jinit_RemoteHighScores_7($abeClientInformation_l, $softwareInformation_l, $gameInfo, $heading_l, $columnTwoHeading_l, $ascending_l, $preload) {
        $this.jinit_HighScores_3($gameInfo.toString_0(), $heading_l, $columnTwoHeading_l)
        $this.initFields_RemoteHighScores()
        $this.abeClientInformation = $abeClientInformation_l
        $this.softwareInformation = $softwareInformation_l
        $this.setAscending_1($ascending_l)
        if ($preload) {
            [RemoteHighScoresProcessorFactory]::getInstance_0().process_3($this, $this.abeClientInformation, $gameInfo)
        }
        return $this
    }
    static [object] getInstance_6($abeClientInformation_l, $softwareInformation_l, $gameInfo, $heading_l, $columnTwoHeading_l, $isAscending) {
        return [RemoteHighScores]::getInstancePreload_7($abeClientInformation_l, $softwareInformation_l, $gameInfo, $heading_l, $columnTwoHeading_l, $isAscending, $true)
        return $null
    }
    static [object] getInstancePreload_7($abeClientInformation_l, $softwareInformation_l, $gameInfo, $heading_l, $columnTwoHeading_l, $isAscending, $preload) {
        $logUtil_l = [LogUtil]::getInstance_0()
        try {
            $highScores = [RemoteHighScores]::hashTable.get_1($gameInfo)
            if (([JR]::isNull($highScores))) {
                $highScores = [RemoteHighScores]::new().jinit_RemoteHighScores_7($abeClientInformation_l, $softwareInformation_l, $gameInfo, $heading_l, $columnTwoHeading_l, $isAscending, $preload)
                [RemoteHighScores]::hashTable.put_2($gameInfo, $highScores)
            }
            return $highScores
        } catch {
            $jcaughtN71478 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71478, [Exception])) {
                $e = $jcaughtN71478
            $commonStrings = [CommonStrings]::getInstance_0()
            $logUtil_l.put_4($commonStrings.EXCEPTION, [RemoteErrorHighScoresSingletonFactory]::getInstance_0(), $commonStrings.GET_INSTANCE, $e)
            return [RemoteErrorHighScoresSingletonFactory]::getInstance_0()
            } else {
                throw $jcaughtN71478
            }
        }
        return $null
    }
    [void] addHighScore_1($newHighScore) {
        [RemoteHighScoresSubmissionProcessorFactory]::getInstance_0().process_3($this, $this.abeClientInformation, $newHighScore)
    }
    [void] update_1($hashtable_l) {
        $this.getList_0().clear_0()
        $vector = $hashtable_l.get_1([RemoteHighScoresData]::getInstance_0().HIGH_SCORES)
        if ((-not [JR]::isNull($vector))) {
            $size = $vector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $highScoreVector = $vector.get_1($index)
                $displayName = $highScoreVector.get_1(0)
                $score = $highScoreVector.get_1(1)
                $longScore = [JLong]::parseLong_1($score)
                $highScore = [HighScore]::new().jinit_HighScore_4([JR]::i32(-1), $displayName, $null, $longScore)
                $this.getList_0().add_1($highScore)
            }
        } else {
            $NEXT_ELEMENT = [StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().NEXT).append_1('Element: ').toString_0()
            $commonStrings = [CommonStrings]::getInstance_0()
            $enumeration = $hashtable_l.elements_0()
            $nextElement = $null
            while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
                $nextElement = $this.enumerationUtil.nextElement_1($enumeration)
                $this.logUtil.putF_3(($NEXT_ELEMENT + [JR]::str($nextElement)), $this, $commonStrings.PROCESS)
            }
        }
    }
    [void] setAscending_1($ascending_l) {
        $this.ascending_0 = $ascending_l
    }
    [object] getAscending_0() {
        return $this.ascending_0
        return $null
    }
    [object] getSoftwareInformation_0() {
        return $this.softwareInformation
        return $null
    }
}


