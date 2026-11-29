# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

class CapitalEventHandlerFactory : JObject {
    static [object] $capitalEventHandlerArray = $null

    static CapitalEventHandlerFactory() {
        [CapitalEventHandlerFactory]::capitalEventHandlerArray = [object[]]::new(10)
        $index = [JR]::i32([CapitalEventHandlerFactory]::capitalEventHandlerArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [CapitalEventHandlerFactory]::capitalEventHandlerArray[$index] = [CapitalEventHandler]::new().jinit_CapitalEventHandler_0()
        }
    }

    [void] initFields_CapitalEventHandlerFactory() {
    }

    [object] jinit_CapitalEventHandlerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CapitalEventHandlerFactory()
        return $this
    }
    
    static [object] getInstance_1($groupInterface) {
        $groupId = $groupInterface.getGroupId_0()
        return [CapitalEventHandlerFactory]::capitalEventHandlerArray[$groupId]
        return $null
    }
    static [void] removeAll_0() {
        $index = [JR]::i32([CapitalEventHandlerFactory]::capitalEventHandlerArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [CapitalEventHandlerFactory]::capitalEventHandlerArray[$index].removeAllListeners_0()
        }
    }
}


