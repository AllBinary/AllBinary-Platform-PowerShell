# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class TerrainEvent : AllBinaryEventObject {
    [object] $basicTerrainInfo = $null

    [void] initFields_TerrainEvent() {
        $this.basicTerrainInfo = [BasicTerrainInfo]::NULL_BASIC_TERRAIN_INFO
    }
    [object] jinit_TerrainEvent_1($basicTerrainInfo_l) {
        $this.jinit_AllBinaryEventObject_1($basicTerrainInfo_l)
        $this.initFields_TerrainEvent()
        $this.setBasicTerrainInfo_1($this.basicTerrainInfo)
        return $this
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("TerrainEvent: `n")
        $stringBuffer.append_1('LayerInterface: ')
        $stringBuffer.append_1($this.basicTerrainInfo.toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getBasicTerrainInfo_0() {
        return $this.basicTerrainInfo
        return $null
    }
    [void] setBasicTerrainInfo_1($basicTerrainInfo_l) {
        $this.basicTerrainInfo = $basicTerrainInfo_l
    }
    [void] setBasicTerrainInfoForCircularStaticPool_1($basicTerrainInfo_l) {
        $this.basicTerrainInfo = $basicTerrainInfo_l
    }
}


