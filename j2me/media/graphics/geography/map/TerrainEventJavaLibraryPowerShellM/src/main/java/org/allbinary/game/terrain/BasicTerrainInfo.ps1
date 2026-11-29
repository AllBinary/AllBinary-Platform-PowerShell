# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class BasicTerrainInfo : JObject {
    [object] $angle = $null
    static [object] $NULL_BASIC_TERRAIN_INFO = $null

    static BasicTerrainInfo() {
        [BasicTerrainInfo]::NULL_BASIC_TERRAIN_INFO = [BasicTerrainInfo]::new().jinit_BasicTerrainInfo_1([AngleFactory]::getInstance_0().NOT_ANGLE)
    }

    [void] initFields_BasicTerrainInfo() {
    }
    [object] jinit_BasicTerrainInfo_1($angle_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicTerrainInfo()
        $this.angle = $angle_l
        return $this
    }
    [object] getAngle_0() {
        return $this.angle
        return $null
    }
    [void] setAngle_1($angle_l) {
        $this.angle = $angle_l
    }
}


