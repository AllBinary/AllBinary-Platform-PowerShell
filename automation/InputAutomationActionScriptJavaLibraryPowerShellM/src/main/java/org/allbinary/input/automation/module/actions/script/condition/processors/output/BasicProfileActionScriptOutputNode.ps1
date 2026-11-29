# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class BasicProfileActionScriptOutputNode : JObject {

    [void] initFields_BasicProfileActionScriptOutputNode() {
    }
    [object] jinit_BasicProfileActionScriptOutputNode_1($node) {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptOutputNode()
        $actionNode = [DomSearchHelper]::getNode_2([GenericProfileActionScriptOutputData]::NAME, $node.getChildNodes_0())
        return $this
    }
    [object] jinit_BasicProfileActionScriptOutputNode_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicProfileActionScriptOutputNode()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptOutputData]::NAME)
        return $node
        return $null
    }
}


