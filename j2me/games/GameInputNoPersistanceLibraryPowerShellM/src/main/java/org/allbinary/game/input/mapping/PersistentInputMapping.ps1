# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping

class PersistentInputMapping : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $enumerationUtil = $null
    [object] $inputMapping = $null
    [object] $inputMappingEventListenerInterface = $null
    [object] $inputPersistance = $null
    [object] $inputMappingEvent = $null
    static [object] $instance = $null

    static PersistentInputMapping() {
        [PersistentInputMapping]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_PersistentInputMapping() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
        $this.inputMapping = [InputToGameKeyMapping]::new().jinit_InputToGameKeyMapping_0()
        $this.inputMappingEventListenerInterface = [NullInputMappingEventListener]::NULL_INPUT_MAPPING_EVENT_LISTENER
        $this.inputMappingEvent = [InputMappingEvent]::new().jinit_InputMappingEvent_1($this)
    }
    static [object] getNullInstance_0() {
        if (([JR]::eq([PersistentInputMapping]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [PersistentInputMapping]::instance = [PersistentInputMapping]::new().jinit_PersistentInputMapping_1([GamePersistanceStrings]::getInstance_0().SAVED_INPUT_CONFIGURATION_RECORD_ID)
        }
        return [PersistentInputMapping]::instance
        return $null
    }
    [object] jinit_PersistentInputMapping_1($name) {
        $this.jinit_JObject_0()
        $this.initFields_PersistentInputMapping()
        $this.inputPersistance = [InputPersistance]::new().jinit_InputPersistance_1($name)
        return $this
    }
    [object] getTotalMapped_0() {
        return $this.getInputMapping_0().getHashtable_0().size_0()
        return $null
    }
    [object] isDefaultNew_0() {
        return $false
        return $null
    }
    [object] getDefault_0() {
        return [InputToGameKeyMapping]::getNullInstance_0()
        return $null
    }
    [void] setDefault_1($abeClientInformation) {
        $this.getInputMapping_0().removeAll_0()
        $this.getInputMapping_0().addMapping_1($this.getDefault_0())
        $this.save_1($abeClientInformation)
    }
    [void] update_1($abeClientInformation) {
        $this.inputPersistance.deleteAll_1($abeClientInformation)
        $this.save_1($abeClientInformation)
    }
    [void] save_1($abeClientInformation) {
        $this.inputPersistance.save_2($abeClientInformation, $this.getInputMapping_0().getHashtable_0())
        $this.inputMappingEvent.setInputToGameKeyMapping_1($this.getInputMapping_0())
        if ((-not [JR]::isNull($this.getInputMappingEventListenerInterface_0()))) {
            $this.getInputMappingEventListenerInterface_0().onInputMappingEvent_1($this.inputMappingEvent)
        }
    }
    [void] init_1($abeClientInformation) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.INIT)
        try {
            $this.inputPersistance.loadAll_1($abeClientInformation)
        } catch {
            $jcaughtN69819 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69819, [Exception])) {
                $e = $jcaughtN69819
            [PreLogUtil]::putOE_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.INIT, $e)
            $this.inputPersistance.deleteRecoreStore_1($abeClientInformation)
            $this.setDefault_1($abeClientInformation)
            $this.inputPersistance.loadAll_1($abeClientInformation)
            } else {
                throw $jcaughtN69819
            }
        }
        $list = $this.inputPersistance.getList_0()
        $totalMappedTo = 0
        $size = $list.size_0()
        $hashtable = $null
        $enumeration = $null
        $mappedToInput = $null
        $gameActionInput = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $hashtable = $list.objectArray[$index]
            $enumeration = $hashtable.keys_0()
            while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
                $mappedToInput = $this.enumerationUtil.nextElement_1($enumeration)
                $gameActionInput = $hashtable.get_1($mappedToInput)
                $totalMappedTo++
                $this.getInputMapping_0().add_2($gameActionInput, $mappedToInput)
            }
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('End - Total Loaded Keys Mapped: ')
        $stringBuffer.appendint_1($this.getTotalMapped_0())
        $stringBuffer.append_1(' to: ')
        $stringBuffer.appendint_1($totalMappedTo)
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.INIT)
    }
    [void] setInputMappingEventListenerInterface_1($inputMappingEventListenerInterface_l) {
        $this.inputMappingEventListenerInterface = $inputMappingEventListenerInterface_l
    }
    [object] getInputMappingEventListenerInterface_0() {
        return $this.inputMappingEventListenerInterface
        return $null
    }
    [object] getInputMapping_0() {
        return $this.inputMapping
        return $null
    }
    [object] isDelete_1($input_) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] isSystemInput_1($input_) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
}


