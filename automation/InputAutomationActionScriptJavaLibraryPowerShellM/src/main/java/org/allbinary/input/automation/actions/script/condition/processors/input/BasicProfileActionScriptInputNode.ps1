# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class BasicProfileActionScriptInputNode : JObject {

    [void] initFields_BasicProfileActionScriptInputNode() {
    }
    [object] jinit_BasicProfileActionScriptInputNode_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptInputNode()
        $actionNode = [DomSearchHelper]::getNode_2([GenericProfileActionScriptInputData]::NAME, $node.getChildNodes_0())
        return $this
    }
    [object] jinit_BasicProfileActionScriptInputNode_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptInputNode()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptInputData]::NAME)
        return $node
        return $null
    }
}


