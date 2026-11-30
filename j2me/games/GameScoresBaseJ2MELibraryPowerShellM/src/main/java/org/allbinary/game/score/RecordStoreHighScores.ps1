# Generated Code Do Not Modify
# package org.allbinary.game.score

class RecordStoreHighScores : HighScores {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $platformRecordIdUtil = $null
    [object] $tsUtil = $null
    [object] $RECORD_ID = $null
    [object] $MAXHIGHSCORES = 0
    [object] $gameInfo = $null
    [object] $abeClientInformation = $null
    [object] $recordComparatorInterface = $null
    static [object] $hashTable = $null

    static RecordStoreHighScores() {
        [RecordStoreHighScores]::hashTable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [void] initFields_RecordStoreHighScores() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.platformRecordIdUtil = [PlatformRecordIdUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.RECORD_ID = '_HS'
        $this.MAXHIGHSCORES = 100
    }
    [object] jinit_RecordStoreHighScores_6($abeClientInformation_l, $gameInfo_l, $name_l, $heading_l, $columnTwoHeading_l, $recordComparatorInterface_l) {
        $this.jinit_HighScores_3($name_l, $heading_l, $columnTwoHeading_l)
        $this.initFields_RecordStoreHighScores()
        $this.abeClientInformation = $abeClientInformation_l
        $this.gameInfo = $gameInfo_l
        $this.recordComparatorInterface = $recordComparatorInterface_l
        $this.load_0()
        return $this
    }
    static [object] getInstance_6($abeClientInformation_l, $gameInfo_l, $highScoreName, $heading_l, $columnTwoHeading_l, $recordComparatorInterface_l) {
        $highScoresCanBeNull = [RecordStoreHighScores]::hashTable.get_1($highScoreName)
        if (([JR]::isNull($highScoresCanBeNull))) {
            $highScores = [RecordStoreHighScores]::new().jinit_RecordStoreHighScores_6($abeClientInformation_l, $gameInfo_l, $highScoreName, $heading_l, $columnTwoHeading_l, $recordComparatorInterface_l)
            [RecordStoreHighScores]::hashTable.put_2($highScores.getName_0(), $highScores)
            return $highScores
        }
        return $highScoresCanBeNull
        return $null
    }
    [object] getRecordId_1($abeClientInformation_l) {
        return $this.platformRecordIdUtil.getRecordId_2($abeClientInformation_l, [StringMaker]::new().jinit_StringMaker_0().append_1([CommonSeps]::getInstance_0().UNDERSCORE).append_1($this.getName_0()).append_1($this.RECORD_ID).toString_0())
        return $null
    }
    [void] addHighScore_1($newHighScore) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Adding HighScore: ').appendlong_1($newHighScore.getScore_0()).toString_0(), $this, $this.commonStrings.ADD)
            if ($this.isTooManyHighScores_0()) {
                $this.logUtil.putF_3('Removing Lowest Score', $this, $this.commonStrings.ADD)
                $this.removeLowestHighScore_0()
            }
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($this.abeClientInformation), $true)
            $highScoreBytes = $newHighScore.getAsBytes_0()
            $recordId = $recordStore.addRecord_3($highScoreBytes, 0, $highScoreBytes.Length)
            $this.load_0()
        } catch {
            $jcaughtN70317 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70317, [RecordStoreException])) {
                $e = $jcaughtN70317
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            } elseif ([JR]::instanceOf($jcaughtN70317, [IOException])) {
                $e = $jcaughtN70317
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            } elseif ([JR]::instanceOf($jcaughtN70317, [Exception])) {
                $e = $jcaughtN70317
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            } else {
                throw $jcaughtN70317
            }
        } finally {
            try {
                if ((-not [JR]::isNull($recordStore))) {
                    [PreLogUtil]::put_3('Closing RecordStore', $this, $this.commonStrings.ADD)
                    $recordStore.closeRecordStore_0()
                }
            } catch {
                $jcaughtN70325 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN70325, [RecordStoreException])) {
                    $e = $jcaughtN70325
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
                } else {
                    throw $jcaughtN70325
                }
            }
        }
    }
    [void] removeLowestHighScore_0() {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($this.abeClientInformation), $true)
            $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
            $scoreComparator = ($this.recordComparatorInterface)
            $bestHighScore = [HighScore]::new().jinit_HighScore_4([JR]::i32(-1), 'none', [GameInfo]::NONE, $scoreComparator.getBestScore_0())
            $recordAsBytes = $null
            $byteArrayInputStream = $null
            $inputStream = $null
            while ($recordEnum.hasNextElement_0()) {
                $id = $recordEnum.nextRecordId_0()
                $recordAsBytes = $this.tsUtil.getRecord_2($recordStore, $id)
                if ((-not [JR]::isNull($recordAsBytes))) {
                    $byteArrayInputStream = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordAsBytes)
                    $inputStream = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStream)
                    $name_l = $inputStream.readUTF_0()
                    $nextScore = $inputStream.readLong_0()
                    $nextCurrentHighScore = [HighScore]::new().jinit_HighScore_4($id, $name_l, [GameInfo]::NONE, $nextScore)
                    if (($this.recordComparatorInterface.compare_2($nextCurrentHighScore.getAsBytes_0(), $bestHighScore.getAsBytes_0()) -eq [RecordComparator]::FOLLOWS)) {
                        $bestHighScore = $nextCurrentHighScore
                    }
                }
            }
            if (($bestHighScore.getId_0() -ne [JR]::i32(-1))) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Removing Lowest HighScore: ').appendlong_1($bestHighScore.getScore_0()).toString_0(), $this, $this.commonStrings.LOAD)
                $recordStore.deleteRecord_1($bestHighScore.getId_0())
            }
        } catch {
            $jcaughtN71399 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71399, [RecordStoreException])) {
                $e = $jcaughtN71399
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removeLowestHighScore', $e)
            } elseif ([JR]::instanceOf($jcaughtN71399, [Exception])) {
                $e = $jcaughtN71399
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removeLowestHighScore', $e)
            } else {
                throw $jcaughtN71399
            }
        } finally {
            try {
                if ((-not [JR]::isNull($recordStore))) {
                    [PreLogUtil]::put_3('Closing RecordStore', $this, 'removeLowestHighScore')
                    $recordStore.closeRecordStore_0()
                }
            } catch {
                $jcaughtN71407 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN71407, [RecordStoreException])) {
                    $e = $jcaughtN71407
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'removeLowestHighScore', $e)
                } else {
                    throw $jcaughtN71407
                }
            }
        }
    }
    [void] load_0() {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($this.abeClientInformation), $true)
            $this.setList_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
            $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
            $recordAsBytes = $null
            $byteArrayInputStream = $null
            $inputStream = $null
            while ($recordEnum.hasNextElement_0()) {
                $id = $recordEnum.nextRecordId_0()
                $recordAsBytes = $this.tsUtil.getRecord_2($recordStore, $id)
                if ((-not [JR]::isNull($recordAsBytes))) {
                    $byteArrayInputStream = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordAsBytes)
                    $inputStream = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStream)
                    try {
                        $name_l = $inputStream.readUTF_0()
                        $score = $inputStream.readLong_0()
                        $newHighScore = [HighScore]::new().jinit_HighScore_4($id, $name_l, [GameInfo]::NONE, $score)
                        $list = $this.getList_0()
                        $size = $list.size_0()
                        $lastIndex = $size
                        $index = 0
                        for (; ($index -lt $size); $index++) {
                            $highScore = $list.objectArray[$index]
                            if (($this.recordComparatorInterface.compare_2($newHighScore.getAsBytes_0(), $highScore.getAsBytes_0()) -eq [RecordComparator]::PRECEDES)) {
                                $lastIndex = $index
                                break
                            }
                        }
                        $list.addAt_2($lastIndex, $newHighScore)
                    } catch {
                        $jcaughtN73681 = [JR]::caught($_)
                        if ([JR]::instanceOf($jcaughtN73681, [EOFException])) {
                            $e = $jcaughtN73681
                        $this.logUtil.put_4('EOF', $this, $this.commonStrings.LOAD, $e)
                        throw [JR]::throwable($e)
                        } else {
                            throw $jcaughtN73681
                        }
                    }
                }
            }
        } catch {
            $jcaughtN72962 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72962, [RecordStoreNotFoundException])) {
                $e = $jcaughtN72962
            $this.logUtil.put_4('No High Scores', $this, $this.commonStrings.LOAD, $e)
            } elseif ([JR]::instanceOf($jcaughtN72962, [RecordStoreException])) {
                $e = $jcaughtN72962
            $this.logUtil.put_4($this.commonStrings.UNKNOWN, $this, $this.commonStrings.LOAD, $e)
            } elseif ([JR]::instanceOf($jcaughtN72962, [IOException])) {
                $e = $jcaughtN72962
            $this.logUtil.put_4($this.commonStrings.UNKNOWN, $this, $this.commonStrings.LOAD, $e)
            } elseif ([JR]::instanceOf($jcaughtN72962, [Exception])) {
                $e = $jcaughtN72962
            $this.logUtil.put_4($this.commonStrings.UNKNOWN, $this, $this.commonStrings.LOAD, $e)
            } else {
                throw $jcaughtN72962
            }
        } finally {
            try {
                if ((-not [JR]::isNull($recordStore))) {
                    [PreLogUtil]::put_3('Closing RecordStore', $this, $this.commonStrings.LOAD)
                    $recordStore.closeRecordStore_0()
                }
            } catch {
                $jcaughtN72970 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN72970, [RecordStoreException])) {
                    $e = $jcaughtN72970
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.LOAD, $e)
                } else {
                    throw $jcaughtN72970
                }
            }
        }
    }
    [object] isTooManyHighScores_0() {
        if (((-not [JR]::isNull($this.getList_0())) -and ($this.getList_0().size_0() -lt $this.MAXHIGHSCORES))) {
            return $false
        } else {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('HighScores RecordStore Max Reached: ').appendint_1($this.MAXHIGHSCORES).toString_0(), $this, 'isTooManyHighScores')
            return $true
        }
        return $null
    }
    [object] isBestScore_1($newHighScore) {
        try {
            if ((-not $this.isTooManyHighScores_0())) {
                $this.logUtil.putF_3('Slot Available for a High Score', $this, 'isBestScore')
                return $true
            } else {
                $list = $this.getList_0()
                $size = $list.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $highScore = $list.objectArray[$index]
                    if (($this.recordComparatorInterface.compare_2($newHighScore.getAsBytes_0(), $highScore.getAsBytes_0()) -eq [RecordComparator]::FOLLOWS)) {
                        $this.logUtil.putF_3('Obtained a High Score', $this, 'isBestScore')
                        return $true
                    }
                }
            }
            $this.logUtil.putF_3('Not a High Score', $this, 'isBestScore')
            return $false
        } catch {
            $jcaughtN75089 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75089, [Exception])) {
                $e = $jcaughtN75089
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD, $e)
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75089
            }
        }
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([HighScores]$this).toString_0())
        $list = $this.getList_0()
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $highScore = $list.objectArray[$index]
            $stringBuffer.append_1($highScore.getScoreString_0())
            $stringBuffer.append_1([CommonSeps]::getInstance_0().COMMA_SEP)
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


