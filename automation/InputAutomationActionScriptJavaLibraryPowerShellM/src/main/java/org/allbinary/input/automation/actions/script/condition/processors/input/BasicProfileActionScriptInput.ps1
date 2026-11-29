# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class BasicProfileActionScriptInput : BasicProfileActionScriptProcessor {
    static [string] $jinterfaces = ' ProfileActionScriptInputInterface '
    [object] $logUtil = $null
    [object] $inputRobotInterface = $null
    [object] $time = 0

    [void] initFields_BasicProfileActionScriptInput() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicProfileActionScriptInput_2($label, $node) {
        $this.jinit_BasicProfileActionScriptProcessor_2($label, $node)
        $this.initFields_BasicProfileActionScriptInput()
        $this.logUtil.putF_3(($this.commonStrings.START + $label), $this, $this.commonStrings.CONSTRUCTOR)
        $actionNode = [DomSearchHelper]::getNode_2([GenericProfileActionScriptInputData]::TYPE, $node.getChildNodes_0())
        $inputTypeString = [DomNodeHelper]::getTextNodeValue_1($actionNode)
        $timeNode = [DomSearchHelper]::getNodeNoThrow_2([GenericProfileActionScriptInputData]::DELAY, $node.getChildNodes_0())
        if ((-not [JR]::isNull($timeNode))) {
            $delayString = [DomNodeHelper]::getTextNodeValue_1($timeNode)
            $this.setTime_1([JInteger]::valueOf_1($delayString).intValue_0())
        } else {
            $this.setTime_1(0)
        }
        $this.setInputRobotInterface_1([InputRobotFactory]::getInstance_0().get_1($inputTypeString))
        return $this
    }
    [object] jinit_BasicProfileActionScriptInput_1($label) {
        $this.jinit_BasicProfileActionScriptProcessor_1($label)
        $this.initFields_BasicProfileActionScriptInput()
        $this.logUtil.putF_3(($this.commonStrings.START + $label), $this, $this.commonStrings.CONSTRUCTOR)
        $inputRobotFactory = [InputRobotFactory]::getInstance_0()
        $hashtable = $inputRobotFactory.get_0()
        $set = $hashtable.keySet_0()
        $iterator = $set.iterator_0()
        $this.setInputRobotInterface_1($inputRobotFactory.get_1($iterator.next_0()))
        $this.setTime_1(0)
        return $this
    }
    [object] getTime_0() {
        return $this.time
        return $null
    }
    [void] setTime_1($time_l) {
        $this.time = $time_l
    }
    [object] BasicProfileActionScriptInput_toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([GenericProfileActionScriptInputData]::TYPE, $this.getInputRobotInterface_0().getName_0())
        $hashMap.put_2([GenericProfileActionScriptInputData]::DELAY, [JInteger]::toString_1($this.getTime_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNodeWithValueNodes_3($document, [GenericProfileActionScriptInputData]::NAME, $this.BasicProfileActionScriptInput_toHashMap_0())
        return $node
        return $null
    }
    [void] setInputRobotInterface_1($inputRobotInterface_l) {
        $this.inputRobotInterface = $inputRobotInterface_l
    }
    [object] getInputRobotInterface_0() {
        return $this.inputRobotInterface
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([BasicProfileActionScriptProcessor]$this).toString_0())
        $stringBuffer.append_1(' Input Type: ')
        if ((-not [JR]::isNull($this.getInputRobotInterface_0()))) {
            $stringBuffer.append_1($this.getInputRobotInterface_0().getName_0())
        } else {
            $stringBuffer.append_1([StringUtil]::getInstance_0().NULL_STRING)
        }
        $stringBuffer.append_1(' Time: ')
        $stringBuffer.appendlong_1([long]($this.getTime_0()))
        return $stringBuffer.toString_0()
        return $null
    }
}


