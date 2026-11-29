# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script

class JTreeInterfaceFactory : JObject {
    [object] $jTreeInterface = $null
    static [object] $instance = $null

    static JTreeInterfaceFactory() {
        [JTreeInterfaceFactory]::instance = [JTreeInterfaceFactory]::new().jinit_JTreeInterfaceFactory_0()
    }

    [void] initFields_JTreeInterfaceFactory() {
    }

    [object] jinit_JTreeInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_JTreeInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [JTreeInterfaceFactory]::instance
        return $null
    }
    [void] set_1($jTreeInterface_l) {
        $this.jTreeInterface = $jTreeInterface_l
    }
    [object] getJTreeInterface_0() {
        return $this.jTreeInterface
        return $null
    }
}


