# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoreNamePersistanceSingleton : JObject {
    [object] $logUtil = $null
    [object] $tsUtil = $null
    [object] $commonStrings = $null
    [object] $platformRecordIdUtil = $null
    [object] $RECORD_ID = $null
    [object] $name = $null
    [object] $nameBasicArrayList = $null
    static [object] $SINGLETON = $null

    static HighScoreNamePersistanceSingleton() {
        [HighScoreNamePersistanceSingleton]::SINGLETON = [HighScoreNamePersistanceSingleton]::new().jinit_HighScoreNamePersistanceSingleton_0()
    }

    [void] initFields_HighScoreNamePersistanceSingleton() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.platformRecordIdUtil = [PlatformRecordIdUtil]::getInstance_0()
        $this.RECORD_ID = '_SN'
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.nameBasicArrayList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_HighScoreNamePersistanceSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_HighScoreNamePersistanceSingleton()
        return $this
    }
    static [object] getInstance_0() {
        return [HighScoreNamePersistanceSingleton]::SINGLETON
        return $null
    }
    [void] clear_0() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [void] deleteAll_2($abeClientInformation, $gameInfo) {
        $size = $this.nameBasicArrayList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $integer = $this.nameBasicArrayList.objectArray[$index]
            $this.delete_3($abeClientInformation, $gameInfo, $integer.intValue_0())
        }
        $this.clear_0()
    }
    [object] getRecordId_1($abeClientInformation) {
        return $this.platformRecordIdUtil.getRecordId_2($abeClientInformation, $this.RECORD_ID)
        return $null
    }
    [void] delete_3($abeClientInformation, $gameInfo, $deleteId) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Deleting: ').appendint_1($deleteId).toString_0(), $this, $this.commonStrings.delete_0)
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $recordStore.deleteRecord_1($deleteId)
        } catch {
            $jcaughtN73241 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73241, [Exception])) {
                $e = $jcaughtN73241
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73241
            }
        } finally {
            if ((-not [JR]::isNull($recordStore))) {
                [PreLogUtil]::put_3('Closing RecordStore', $this, $this.commonStrings.delete_0)
                $recordStore.closeRecordStore_0()
            }
        }
    }
    [object] getIds_0() {
        return $this.nameBasicArrayList
        return $null
    }
    [object] load_2($abeClientInformation, $gameInfo) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            if (([JR]::eq($this.name, [StringUtil]::getInstance_0().EMPTY_STRING))) {
                $LOADING_ID = 'Loading id: '
                $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
                $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
                $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
                $recordAsBytes = $null
                $byteArrayInputStream = $null
                $inputStream = $null
                while ($recordEnum.hasNextElement_0()) {
                    $id = $recordEnum.nextRecordId_0()
                    $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($LOADING_ID).appendint_1($id).toString_0(), $this, $this.commonStrings.LOAD)
                    $recordAsBytes = $this.tsUtil.getRecord_2($recordStore, $id)
                    $byteArrayInputStream = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordAsBytes)
                    $inputStream = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStream)
                    while (($inputStream.available_0() -gt 0)) {
                        $this.name = $inputStream.readUTF_0()
                    }
                    $this.nameBasicArrayList.add_1($smallIntegerSingletonFactory.getAt_1($id))
                }
            }
        } catch {
            $jcaughtN73788 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73788, [Exception])) {
                $e = $jcaughtN73788
            $this.save_3($abeClientInformation, $gameInfo, $this.name)
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.EXCEPTION_LABEL).append_1([ExceptionUtil]::getInstance_0().getStackTrace_1($e)).toString_0(), $this, $this.commonStrings.LOAD)
            } else {
                throw $jcaughtN73788
            }
        } finally {
            try {
                if ((-not [JR]::isNull($recordStore))) {
                    [PreLogUtil]::put_3('Closing RecordStore', $this, $this.commonStrings.LOAD)
                    $recordStore.closeRecordStore_0()
                }
            } catch {
                $jcaughtN73796 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN73796, [RecordStoreException])) {
                    $e = $jcaughtN73796
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.LOAD, $e)
                } else {
                    throw $jcaughtN73796
                }
            }
        }
        return $this.name
        return $null
    }
    [void] save_3($abeClientInformation, $gameInfo, $name_l) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Saving: ').append_1($name_l).toString_0(), $this, $this.commonStrings.SAVE)
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $outputStream = [DataOutputStream]::new().jinit_DataOutputStream_1($byteArrayOutputStream)
            $outputStream.writeUTF_1($name_l)
            $savedGameBytes = $byteArrayOutputStream.toByteArray_0()
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.Length)
            $this.name = $name_l
        } catch {
            $jcaughtN75197 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75197, [Exception])) {
                $e = $jcaughtN75197
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.SAVE, $e)
            } else {
                throw $jcaughtN75197
            }
        } finally {
            try {
                if ((-not [JR]::isNull($recordStore))) {
                    [PreLogUtil]::put_3('Closing RecordStore', $this, $this.commonStrings.SAVE)
                    $recordStore.closeRecordStore_0()
                }
            } catch {
                $jcaughtN75205 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN75205, [RecordStoreException])) {
                    $e = $jcaughtN75205
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.SAVE, $e)
                } else {
                    throw $jcaughtN75205
                }
            }
        }
    }
}


