# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ProfileActionScriptOutputFactory : JObject {

    [void] initFields_ProfileActionScriptOutputFactory() {
    }
    [object] jinit_ProfileActionScriptOutputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProfileActionScriptOutputFactory()
        return $this
    }
    static [object] getInstance_1($node) {
        $profileActionScriptOutputInterface = $null
        if ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([ImageActionScriptOutputData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptOutputInterface = [ImageActionScriptOutput]::new().jinit_ImageActionScriptOutput_1($node)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such ActionScript Output'))
        }
        return $profileActionScriptOutputInterface
        return $null
    }
}


