# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition

class ProfileActionScriptConditionFactory : JObject {

    [void] initFields_ProfileActionScriptConditionFactory() {
    }
    [object] jinit_ProfileActionScriptConditionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProfileActionScriptConditionFactory()
        return $this
    }
    static [object] getInstance_1($node) {
        $profileActionScriptConditionInterface = $null
        if ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([ColorAtActionScriptConditionData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptConditionInterface = [ColorAtActionScriptCondition]::new().jinit_ColorAtActionScriptCondition_1($node)
        } elseif ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([TimeIntervalActionScriptConditionData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptConditionInterface = [TimeIntervalActionScriptCondition]::new().jinit_TimeIntervalActionScriptCondition_1($node)
        } elseif ((-not [JR]::isNull([DomSearchHelper]::getNodeNoThrow_2([AlwaysActionScriptConditionData]::NAME, $node.getChildNodes_0())))) {
            $profileActionScriptConditionInterface = [AlwaysActionScriptCondition]::new().jinit_AlwaysActionScriptCondition_1($node)
        }
        return $profileActionScriptConditionInterface
        return $null
    }
}


