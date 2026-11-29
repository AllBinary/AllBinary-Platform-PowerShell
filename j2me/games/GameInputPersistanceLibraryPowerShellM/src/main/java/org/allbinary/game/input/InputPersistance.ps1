# Generated Code Do Not Modify
# package org.allbinary.game.input

class InputPersistance : BasicPersitance {
    [object] $tsUtil = $null
    [object] $hashtableUtil = $null

    [void] initFields_InputPersistance() {
        $this.tsUtil = [TsUtil]::getInstance_0()
        $this.hashtableUtil = [HashtableUtil]::getInstance_0()
    }
    [object] jinit_InputPersistance_1($name) {
        $this.jinit_BasicPersitance_1($name)
        $this.initFields_InputPersistance()
        return $this
    }
    [void] loadAll_1($abeClientInformation) {
        $recordStore = [NullRecordStore]::NULL_RECORD_STORE
        try {
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $recordEnum = $recordStore.enumerateRecords_3([NullRecordFilter]::NULL_RECORD_FILTER, [NullRecordComparator]::NULL_RECORD_COMPARATOR, $true)
            $gameActionInputId = 0L
            $inputId = 0L
            $gameActionInput = $null
            $input_ = $null
            $hashtable = $null
            $gameKeyFactory = [GameKeyMappingFactory]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $inputFactory = [InputFactory]::getInstance_0()
            $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
            $stdUtil = [StdUtil]::getInstance_0()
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
                    $hashtable = $stdUtil.createHashtable_0()
                    $value = 0
                    while (($inputStream.available_0() -gt 0)) {
                        $gameActionInputIdAsString = $inputStream.readUTF_0()
                        $value = [JInteger]::parseInt_1($gameActionInputIdAsString)
                        $gameActionInputId = [long]($value)
                        $inputStream.readUTF_0()
                        $value = [JInteger]::parseInt_1($inputStream.readUTF_0())
                        $inputId = [long]($value)
                        $gameActionInput = $gameKeyFactory.getGameKey_1([JR]::i32($gameActionInputId))
                        $input_ = $inputFactory.getInstanceById_1([JR]::i32($inputId))
                        if ((([JR]::eq($input_, $inputFactory.NO_INPUT)) -or ([JR]::isNull($gameActionInput)))) {
                            $stringBuffer.delete_2(0, $stringBuffer.length_0())
                            if (([JR]::eq($input_, $inputFactory.NO_INPUT))) {
                                $stringBuffer.append_1($this.persistanceStrings.ERROR_LOADING_ID)
                                $stringBuffer.appendlong_1($inputId)
                                $stringBuffer.append_1($this.persistanceStrings.GAME_ACTION_INPUT)
                                $stringBuffer.appendlong_1($gameActionInputId)
                                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $this.persistanceStrings.LOAD_ALL)
                            }
                            if (([JR]::isNull($gameActionInput))) {
                                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                                $stringBuffer.append_1($this.persistanceStrings.ERROR_LOADING)
                                $stringBuffer.appendlong_1($gameActionInputId)
                                $stringBuffer.append_1($this.persistanceStrings.ID)
                                $stringBuffer.appendlong_1($inputId)
                                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $this.persistanceStrings.LOAD_ALL)
                            }
                        } else {
                        }
                        $hashtable.put_2($input_, $gameActionInput)
                    }
                    $this.valueList.add_1($hashtable)
                    $this.idList.add_1($smallIntegerSingletonFactory.getAt_1($id))
                } else {
                }
            }
        } catch {
            $jcaughtN72849 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72849, [Exception])) {
                $e = $jcaughtN72849
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72849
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
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            [PreLogUtil]::put_3($stringBuffer.append_1($this.persistanceStrings.SAVING).append_1([StringUtil]::getInstance_0().toString_1($hashtable)).toString_0(), $this, $this.commonStrings.SAVE)
            $recordStore = [RecordStore]::openRecordStore_2($this.getRecordId_1($abeClientInformation), $true)
            $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $outputStream = [DataOutputStream]::new().jinit_DataOutputStream_1($byteArrayOutputStream)
            $gameActionInput = $null
            $list_l = $null
            $input_ = $null
            $savedGameBytes = $null
            $commonSeps = [CommonSeps]::getInstance_0()
            $smallIntegerSingletonFactory = [SmallIntegerSingletonFactory]::getInstance_0()
            $inputObjectArray = $this.hashtableUtil.getKeysAsArray_1($hashtable)
            $size = $inputObjectArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $gameActionInput = $inputObjectArray[$index]
                $list_l = $hashtable.get_1($inputObjectArray[$index])
                $index2 = 0
                for (; ($index2 -lt $list_l.size_0()); $index2++) {
                    $gameActionInputIdAsString = $smallIntegerSingletonFactory.getAt_1($gameActionInput.getId_0()).toString_0()
                    $outputStream.writeUTF_1($gameActionInputIdAsString)
                    $outputStream.writeUTF_1($commonSeps.EQUALS)
                    $input_ = $list_l.objectArray[$index2]
                    $inputIdAsString = $smallIntegerSingletonFactory.getAt_1($input_.getId_0()).toString_0()
                    $outputStream.writeUTF_1($inputIdAsString)
                }
            }
            $savedGameBytes = $byteArrayOutputStream.toByteArray_0()
            $recordStore.addRecord_3($savedGameBytes, 0, $savedGameBytes.Length)
        } catch {
            $jcaughtN75367 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75367, [Exception])) {
                $e = $jcaughtN75367
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN75367
            }
        } finally {
            if ((-not [JR]::isNull($recordStore))) {
                [PreLogUtil]::put_3($this.persistanceStrings.CLOSING_RECORDSTORE, $this, $this.commonStrings.SAVE)
                $recordStore.closeRecordStore_0()
            }
        }
    }
}


