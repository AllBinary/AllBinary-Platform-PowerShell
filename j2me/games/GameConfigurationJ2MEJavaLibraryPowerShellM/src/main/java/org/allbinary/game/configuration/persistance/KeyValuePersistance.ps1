# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

class KeyValuePersistance : BasicPersitance {
    [object] $tsUtil = $null

    [void] initFields_KeyValuePersistance() {
        $this.tsUtil = [TsUtil]::getInstance_0()
    }
    [object] jinit_KeyValuePersistance_1($recordId_l) {
        $this.jinit_BasicPersitance_1($recordId_l)
        $this.initFields_KeyValuePersistance()
        return $this
    }
    [void] loadAll_1($abeClientInformation) {
        $this.loadAllSize_2($abeClientInformation, 1)
    }
    [void] loadAllSize_2($abeClientInformation, $size) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
            $hashtable = $null
            $name = $null
            $value = $null
            $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $recordAsBytes = $null
            $byteArrayInputStream = $null
            $inputStream = $null
            while ($recordEnum.hasNextElement_0()) {
                $id = $recordEnum.nextRecordId_0()
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $this.logUtil.putF_3($stringBuffer.append_1($this.persistanceStrings.LOADING_ID).appendint_1($id).toString_0(), $this, $this.persistanceStrings.LOAD_ALL)
                $recordAsBytes = $this.tsUtil.getRecord_2($recordStore, $id)
                if ((-not [JR]::isNull($recordAsBytes))) {
                    $byteArrayInputStream = [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($recordAsBytes)
                    $inputStream = [DataInputStream]::new().jinit_DataInputStream_1($byteArrayInputStream)
                    $hashtable = [ABHashtable]::new().jinit_ABHashtable_0()
                    $index = 0
                    for (; ($index -lt $size); $index++) {
                        $name = $inputStream.readUTF_0()
                        $inputStream.readUTF_0()
                        $value = $inputStream.readUTF_0()
                        $hashtable.put_2($name, $value)
                    }
                    $this.valueList.add_1($hashtable)
                    $this.idList.add_1($smallIntegerSingletonFactory.getAt_1($id))
                }
            }
        } catch {
            $jcaughtN71857 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71857, [Exception])) {
                $e = $jcaughtN71857
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71857
            }
        } finally {
            if ((-not [JR]::isNull($recordStore))) {
                [PreLogUtil]::put_3($this.persistanceStrings.CLOSING_RECORDSTORE, $this, $this.persistanceStrings.LOAD_ALL)
                $recordStore.closeRecordStore_0()
            }
        }
    }
    [void] save_2($abeClientInformation, $hashtable) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.persistanceStrings.SAVING).append_1([StringUtil]::getInstance_0().toString_1($hashtable)).toString_0(), $this, $this.commonStrings.SAVE)
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $outputStream = [DataOutputStream]::new().jinit_DataOutputStream_1($byteArrayOutputStream)
            $value = $null
            $commonSeps = [CommonSeps]::getInstance_0()
            $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($hashtable)
            $anyType = $null
            $size = $objectArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $outputStream.writeUTF_1($objectArray[$index])
                $outputStream.writeUTF_1($commonSeps.EQUALS)
                $anyType = $objectArray[$index]
                $value = $hashtable.get_1($anyType)
                $outputStream.writeUTF_1($value)
            }
            $tsUtil_l = [TsUtil]::getInstance_0()
            $savedGameBytes = $tsUtil_l.getByteArray_1($byteArrayOutputStream.toString_0())
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.Length)
        } catch {
            $jcaughtN73302 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73302, [Exception])) {
                $e = $jcaughtN73302
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73302
            }
        } finally {
            if ((-not [JR]::isNull($recordStore))) {
                [PreLogUtil]::put_3($this.persistanceStrings.CLOSING_RECORDSTORE, $this, $this.commonStrings.SAVE)
                $recordStore.closeRecordStore_0()
            }
        }
    }
    [object] get_1($index) {
        $hashtable = $this.valueList.objectArray[$index]
        return $hashtable
        return $null
    }
}


