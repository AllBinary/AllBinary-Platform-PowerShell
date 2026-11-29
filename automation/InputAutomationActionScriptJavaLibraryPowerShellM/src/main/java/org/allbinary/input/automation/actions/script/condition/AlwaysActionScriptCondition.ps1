# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class AlwaysActionScriptCondition : BasicProfileActionScriptCondition {
    static [string] $jinterfaces = ' AlwaysActionScriptConditionInterface '
    [object] $logUtil = $null
    [object] $alwaysActionScriptConditionJPanel = $null
    [object] $isOn = $false
    static [object] $NAME = 'Always On/Off'

    [void] initFields_AlwaysActionScriptCondition() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AlwaysActionScriptCondition_1($node) {
        $this.jinit_BasicProfileActionScriptCondition_2([AlwaysActionScriptCondition]::NAME, $node)
        $this.initFields_AlwaysActionScriptCondition()
        $actionNode = [DomSearchHelper]::getNode_2([AlwaysActionScriptConditionData]::NAME, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionNode))) {
            $nodeList = $actionNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $childNode = $nodeList.item_1($index)
                if (($childNode.getNodeName_0().compareTo_1([AlwaysActionScriptConditionData]::IS_ON) -eq 0)) {
                    $booleanString = [DomNodeHelper]::getTextNodeValue_1($childNode)
                    $this.setIsOn_1($booleanString.booleanValue_0())
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Condition Unknown Node'))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Action Script Condition Node Null'))
        }
        $this.init_0()
        return $this
    }
    [object] jinit_AlwaysActionScriptCondition_0() {
        $this.jinit_BasicProfileActionScriptCondition_1([AlwaysActionScriptCondition]::NAME)
        $this.initFields_AlwaysActionScriptCondition()
        $this.init_0()
        return $this
    }
    [void] init_0() {
        $this.alwaysActionScriptConditionJPanel = [AlwaysActionScriptConditionJPanel]::new().jinit_AlwaysActionScriptConditionJPanel_1($this)
    }
    [object] isIsOn_0() {
        return $this.isOn
        return $null
    }
    [void] setIsOn_1($isOn_l) {
        $this.isOn = $isOn_l
    }
    [void] showDialog_0() {
        $this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog_0().setVisible_1($true)
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([AlwaysActionScriptConditionData]::IS_ON, [JBoolean]::toString_1($this.isIsOn_0()))
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = ([BasicProfileActionScriptCondition]$this).toXmlNode_1($document)
        $node.appendChild_1([ModDomHelper]::createNodeWithValueNodes_3($document, [AlwaysActionScriptConditionData]::NAME, $this.toHashMap_0()))
        return $node
        return $null
    }
    [object] shouldProcess_1($frame) {
        if ($this.isIsOn_0()) {
            return ([BasicProfileActionScriptCondition]$this).shouldProcess_1($frame)
        }
        return $false
        return $null
    }
    [void] log_0() {
        $this.logUtil.putF_3(('Is On: ' + [JR]::str($this.isIsOn_0())), $this, 'log')
    }
}


