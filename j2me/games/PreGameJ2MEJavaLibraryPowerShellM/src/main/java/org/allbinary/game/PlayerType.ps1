# Generated Code Do Not Modify
# package org.allbinary.game

class PlayerType : JObject {
    [object] $id = 0
    [object] $name = $null

    [void] initFields_PlayerType() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_PlayerType_2($name_l, $value) {
        $this.jinit_JObject_0()
        $this.initFields_PlayerType()
        $this.name = $name_l
        $this.id = $value
        return $this
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] toString_0() {
        return $this.getName_0()
        return $null
    }
}


