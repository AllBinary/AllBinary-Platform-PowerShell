# Generated Code Do Not Modify
# package org.allbinary.logic.io

class AbIOSystem : JObject {
    [object] $type = $null
    static [object] $instance = $null

    static AbIOSystem() {
        [AbIOSystem]::instance = [AbIOSystem]::new().jinit_AbIOSystem_0()
    }

    [void] initFields_AbIOSystem() {
        $this.type = 'java.io'
    }

    [object] jinit_AbIOSystem_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbIOSystem()
        return $this
    }
    static [object] getInstance_0() {
        return [AbIOSystem]::instance
        return $null
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] isType_1($type_l) {
        if (([JR]::eq($this.type.compareTo_1($type_l), 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


