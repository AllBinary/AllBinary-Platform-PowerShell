# Generated Code Do Not Modify
# package org.allbinary.game.input

class InputPersistance : BasicPersitance {
    [object] $hashtableUtil = $null

    [void] initFields_InputPersistance() {
        $this.hashtableUtil = [HashtableUtil]::getInstance_0()
    }
    [object] jinit_InputPersistance_1($name) {
        $this.jinit_BasicPersitance_1($name)
        $this.initFields_InputPersistance()
        return $this
    }
    [void] loadAll_1($abeClientInformation) {
        $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
        $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
        $hashtable = $null
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
        $id = 0
        while ($recordEnum.hasNextElement_0()) {
            $id = $recordEnum.nextRecordId_0()
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $this.logUtil.putF_3($stringBuffer.append_1($this.persistanceStrings.LOADING_ID).appendint_1($id).toString_0(), $this, $this.persistanceStrings.LOAD_ALL)
            $hashtable = [StdUtil]::getInstance_0().createHashtable_0()
            $this.valueList.add_1($hashtable)
            $this.idList.add_1($smallIntegerSingletonFactory.getAt_1($id))
        }
        $recordStore.closeRecordStore_0()
    }
    [void] save_2($abeClientInformation, $hashtable) {
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.persistanceStrings.NOT_SAVING).append_1([StringUtil]::getInstance_0().toString_1($hashtable)).toString_0(), $this, $this.commonStrings.SAVE)
        $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
        $gameActionInput = $null
        $list_l = $null
        $input_ = $null
        $inputObjectArray = $this.hashtableUtil.getKeysAsArray_1($hashtable)
        $size = $inputObjectArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameActionInput = $inputObjectArray[$index]
            $list_l = $hashtable.get_1($inputObjectArray[$index])
            $index2 = 0
            for (; ($index2 -lt $list_l.size_0()); $index2++) {
                $input_ = $list_l.get_1($index2)
            }
        }
        $recordStore.closeRecordStore_0()
    }
}


