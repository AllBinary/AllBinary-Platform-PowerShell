# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

class GenericProfileActionScript : DefaultMutableTreeNode {
    static [string] $jinterfaces = ' ProfileActionScriptNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $genericProfileActionJPanel = $null
    [object] $profileActionConditionInterfaceVector = $null
    static [object] $NAME = 'Root'

    [void] initFields_GenericProfileActionScript() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_GenericProfileActionScript_2($genericProfileActionJPanel_l, $node) {
        $this.jinit_DefaultMutableTreeNode_1([GenericProfileActionScript]::NAME)
        $this.initFields_GenericProfileActionScript()
        $this.genericProfileActionJPanel = $genericProfileActionJPanel_l
        $this.setProfileActionConditionInterfaceVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        $actionScriptNode = [DomSearchHelper]::getNode_2([GenericProfileActionData]::SCRIPT, $node.getChildNodes_0())
        if ((-not [JR]::isNull($actionScriptNode))) {
            $nodeList = $actionScriptNode.getChildNodes_0()
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $actionConditionNode = $nodeList.item_1($index)
                if (([JR]::eq($actionConditionNode.getNodeType_0(), [Node]::ELEMENT_NODE))) {
                    $this.addCondition_1([ProfileActionScriptConditionFactory]::getInstance_1($actionConditionNode))
                }
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Profile Action Script Node Null'))
        }
        return $this
    }
    [object] jinit_GenericProfileActionScript_1($genericProfileActionJPanel_l) {
        $this.jinit_DefaultMutableTreeNode_0()
        $this.initFields_GenericProfileActionScript()
        $this.genericProfileActionJPanel = $genericProfileActionJPanel_l
        $this.setProfileActionConditionInterfaceVector_1([BasicArrayListD]::new().jinit_BasicArrayListD_0())
        return $this
    }
    [void] addCondition_1($profileActionScriptNodeInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'addCondition')
        $this.getProfileActionConditionInterfaceVector_0().add_1($profileActionScriptNodeInterface)
        $this.add_1($profileActionScriptNodeInterface)
    }
    [void] removeCondition_1($profileActionScriptNodeInterface) {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'removeCondition')
        $this.getProfileActionConditionInterfaceVector_0().remove_1($profileActionScriptNodeInterface)
        $this.remove_1($profileActionScriptNodeInterface)
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.logUtil.putF_3(('HashMap: ' + $hashMap.toString_0()), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
    [object] getProfileActionConditionInterfaceVector_0() {
        return $this.profileActionConditionInterfaceVector
        return $null
    }
    [void] setProfileActionConditionInterfaceVector_1($profileActionConditionInterfaceVector_l) {
        $this.profileActionConditionInterfaceVector = $profileActionConditionInterfaceVector_l
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionData]::SCRIPT)
        $vector = $this.getProfileActionConditionInterfaceVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $profileActionConditionInterface = $vector.get_1($index)
            $node.appendChild_1($profileActionConditionInterface.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


