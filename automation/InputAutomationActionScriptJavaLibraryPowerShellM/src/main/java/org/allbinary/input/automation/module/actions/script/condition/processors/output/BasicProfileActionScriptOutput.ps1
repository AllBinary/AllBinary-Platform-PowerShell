# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class BasicProfileActionScriptOutput : BasicProfileActionScriptProcessor {
    static [string] $jinterfaces = ' ProfileActionScriptOutputInterface '

    [void] initFields_BasicProfileActionScriptOutput() {
    }
    [object] jinit_BasicProfileActionScriptOutput_2($label, $node) {
        $this.jinit_BasicProfileActionScriptProcessor_2($label, $node)
        $this.initFields_BasicProfileActionScriptOutput()
        return $this
    }
    [object] jinit_BasicProfileActionScriptOutput_1($label) {
        $this.jinit_BasicProfileActionScriptProcessor_1($label)
        $this.initFields_BasicProfileActionScriptOutput()
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionScriptOutputData]::NAME)
        return $node
        return $null
    }
}


