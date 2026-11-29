# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input

class ProfileActionScriptInputFactory : JObject {

    [void] initFields_ProfileActionScriptInputFactory() {
    }
    [object] jinit_ProfileActionScriptInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProfileActionScriptInputFactory()
        return $this
    }
    static [object] getInstance_1($node) {
        $profileActionScriptInputInterface = $null
        if ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([KeyboardActionScriptInputData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptInputInterface = [KeyboardActionScriptInput]::new().jinit_KeyboardActionScriptInput_1($node)
        } elseif ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([MouseActionScriptInputData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptInputInterface = [MouseActionScriptInput]::new().jinit_MouseActionScriptInput_1($node)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such ActionScript Input'))
        }
        return $profileActionScriptInputInterface
        return $null
    }
}


