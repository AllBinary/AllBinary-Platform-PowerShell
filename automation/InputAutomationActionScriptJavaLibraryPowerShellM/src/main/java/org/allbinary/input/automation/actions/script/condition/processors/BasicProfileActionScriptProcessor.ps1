# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors

class BasicProfileActionScriptProcessor : ProfileActionScriptItem {
    static [string] $jinterfaces = ' ProfileActionScriptProcessorInterface '

    [void] initFields_BasicProfileActionScriptProcessor() {
    }
    [object] jinit_BasicProfileActionScriptProcessor_2($label, $node) {
        $this.jinit_ProfileActionScriptItem_2($label, $node)
        $this.initFields_BasicProfileActionScriptProcessor()
        return $this
    }
    [object] jinit_BasicProfileActionScriptProcessor_1($label) {
        $this.jinit_ProfileActionScriptItem_1($label)
        $this.initFields_BasicProfileActionScriptProcessor()
        return $this
    }
    [void] actionPerformed_1($actionEvent) {
        ([ProfileActionScriptItem]$this).actionPerformed_1($actionEvent)
        if (($actionEvent.getActionCommand_0().compareTo_1([ProfileActionScriptItem]::DELETE) -eq 0)) {
            if ([JR]::instanceOf($this.getParent_0(), [ProfileActionScriptConditionInterface])) {
                $profileActionScriptConditionInterface = $this.getParent_0()
                $profileActionScriptConditionInterface.removeProcessor_1($this)
                [JTreeInterfaceFactory]::getInstance_0().getJTreeInterface_0().updateJTree_0()
            }
        }
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptProcessorData]::NAME)
        return $node
        return $null
    }
}


