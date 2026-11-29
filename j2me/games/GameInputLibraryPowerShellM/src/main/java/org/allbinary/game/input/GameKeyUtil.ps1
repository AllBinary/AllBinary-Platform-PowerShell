# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameKeyUtil : JObject {
    static [object] $instance = $null

    static GameKeyUtil() {
        [GameKeyUtil]::instance = [GameKeyUtil]::new().jinit_GameKeyUtil_0()
    }

    [void] initFields_GameKeyUtil() {
    }

    [object] jinit_GameKeyUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyUtil()
        return $this
    }
    [object] isDirectionKey_1($key) {
        if ((((($key -eq [Canvas]::UP) -or ($key -eq [Canvas]::DOWN)) -or ($key -eq [Canvas]::LEFT)) -or ($key -eq [Canvas]::RIGHT))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    static [object] getInstance_0() {
        return [GameKeyUtil]::instance
        return $null
    }
}


