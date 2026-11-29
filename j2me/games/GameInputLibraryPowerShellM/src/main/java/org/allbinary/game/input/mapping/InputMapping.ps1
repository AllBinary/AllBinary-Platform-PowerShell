# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping

class InputMapping : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $hashtable = $null
    [object] $mappedList = $null

    [void] initFields_InputMapping() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
        $this.mappedList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_InputMapping_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputMapping()
        return $this
    }
    [object] getTotalMapped_0() {
        return $this.hashtable.size_0()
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
    [void] removeAll_0() {
        $this.hashtable.clear_0()
        $this.mappedList.clear_0()
    }
    [void] remove_2($input_, $mappedToInput) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $stringBuffer.append_1([CommonLabels]::getInstance_0().START_LABEL)
        $stringBuffer.append_1($stringUtil.toString_1($input_))
        $stringBuffer.append_1(' == ')
        $stringBuffer.append_1($stringUtil.toString_1($mappedToInput))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'InputMapping::remove')
        $list = $this.getMappedInput_1($input_)
        if ($list.contains_1($mappedToInput)) {
            $list.remove_1($mappedToInput)
            $this.mappedList.remove_1($mappedToInput)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('Removed: ')
            $stringBuffer.append_1($stringUtil.toString_1($input_))
            $stringBuffer.append_1(' == ')
            $stringBuffer.append_1($stringUtil.toString_1($mappedToInput))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'InputMapping::remove')
        } else {
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('Not Deleted: ')
            $stringBuffer.append_1($stringUtil.toString_1($input_))
            $stringBuffer.append_1(' == ')
            $stringBuffer.append_1($stringUtil.toString_1($mappedToInput))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'InputMapping::remove')
        }
    }
    [void] addMapping_1($inputToGameKeyMapping) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] add_2($input_, $mappedToInput) {
        $list = $this.getMappedInput_1($input_)
        if ((-not $list.contains_1($mappedToInput))) {
            $list.add_1($mappedToInput)
            $this.mappedList.add_1($mappedToInput)
        }
    }
    [object] isMapped_1($input_) {
        return $this.mappedList.contains_1($input_)
        return $null
    }
    [object] getMappedInput_1($id) {
        $mappingInputCanBeNullList = $this.hashtable.get_1($id)
        if (([JR]::isNull($mappingInputCanBeNullList))) {
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $this.hashtable.put_2($id, $list)
            return $list
        }
        return $mappingInputCanBeNullList
        return $null
    }
    [object] getHashtable_0() {
        return $this.hashtable
        return $null
    }
}


