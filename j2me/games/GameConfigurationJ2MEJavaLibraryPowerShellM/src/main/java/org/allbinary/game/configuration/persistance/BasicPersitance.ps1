# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class BasicPersitance : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $persistanceStrings = $null
    [object] $platformRecordIdUtil = $null
    [object] $recordId = $null
    [object] $valueList = $null
    [object] $idList = $null

    [void] initFields_BasicPersitance() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.persistanceStrings = [PersistanceStrings]::getInstance_0()
        $this.platformRecordIdUtil = [PlatformRecordIdUtil]::getInstance_0()
        $this.valueList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.idList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_BasicPersitance_1($recordId_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicPersitance()
        $this.recordId = $recordId_l
        return $this
    }
    [void] deleteRecoreStore_1($abeClientInformation) {
        [RecordStore]::deleteRecordStore_1($this.getRecordId_1($abeClientInformation))
    }
    [void] deleteAll_1($abeClientInformation) {
        $size = $this.idList.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $integer = $this.idList.objectArray[$index]
            $this.delete_2($abeClientInformation, $integer.intValue_0())
        }
        $this.clear_0()
    }
    [void] delete_2($abeClientInformation, $deleteId) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.persistanceStrings.DELETING_WITH_ID).appendint_1($deleteId).toString_0(), $this, $this.commonStrings.delete_0)
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $recordStore.deleteRecord_1($deleteId)
        } catch {
            $jcaughtN68321 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68321, [Exception])) {
                $e = $jcaughtN68321
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68321
            }
        } finally {
            if ((-not [JR]::isNull($recordStore))) {
                [PreLogUtil]::put_3($this.persistanceStrings.CLOSING_RECORDSTORE, $this, $this.commonStrings.delete_0)
                $recordStore.closeRecordStore_0()
            }
        }
    }
    [object] getRecordId_1($abeClientInformation) {
        return $this.platformRecordIdUtil.getRecordId_2($abeClientInformation, $this.recordId)
        return $null
    }
    [object] getList_0() {
        return $this.valueList
        return $null
    }
    [object] getIds_0() {
        return $this.idList
        return $null
    }
    [void] clear_0() {
        $this.valueList.clear_0()
        $this.idList.clear_0()
    }
}


