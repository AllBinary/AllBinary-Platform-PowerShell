# Generated Code Do Not Modify
# package org.allbinary.game

class GameMode : JObject {
    [object] $name = $null
    static [object] $NONE = $null
    static [object] $SERVER = $null
    static [object] $CLIENT = $null

    static GameMode() {
        [GameMode]::NONE = [GameMode]::new().jinit_GameMode_1([StringUtil]::getInstance_0().NULL_STRING)
        [GameMode]::SERVER = [GameMode]::new().jinit_GameMode_1('Server')
        [GameMode]::CLIENT = [GameMode]::new().jinit_GameMode_1('Client')
    }

    [void] initFields_GameMode() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_GameMode_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GameMode()
        $this.setName_1($name_l)
        return $this
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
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


