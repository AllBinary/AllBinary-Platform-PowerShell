# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors

class BasicProfileActionScriptProcessorNode : JObject {

    [void] initFields_BasicProfileActionScriptProcessorNode() {
    }
    [object] jinit_BasicProfileActionScriptProcessorNode_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptProcessorNode()
        $actionNode = [DomSearchHelper]::getNode_2([GenericProfileActionScriptProcessorData]::NAME, $node.getChildNodes_0())
        return $this
    }
    [object] jinit_BasicProfileActionScriptProcessorNode_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptProcessorNode()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptProcessorData]::NAME)
        return $node
        return $null
    }
}


