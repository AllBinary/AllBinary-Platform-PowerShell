# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapStrings : JObject {
    [object] $DEFAULT = $null
    [object] $OTHER = $null
    [object] $WALL = $null
    [object] $OFF_MAP = $null
    [object] $FLOOR = $null
    [object] $DOOR = $null
    [object] $STAIRS_UP = $null
    [object] $STAIRS_DOWN = $null
    static [object] $instance = $null

    static BasicTopViewGeographicMapStrings() {
        [BasicTopViewGeographicMapStrings]::instance = [BasicTopViewGeographicMapStrings]::new().jinit_BasicTopViewGeographicMapStrings_0()
    }

    [void] initFields_BasicTopViewGeographicMapStrings() {
        $this.DEFAULT = 'Default'
        $this.OTHER = 'Other'
        $this.WALL = 'Wall'
        $this.OFF_MAP = 'OffMap'
        $this.FLOOR = 'Floor'
        $this.DOOR = 'Door'
        $this.STAIRS_UP = 'StairsUp'
        $this.STAIRS_DOWN = 'StairsDown'
    }

    [object] jinit_BasicTopViewGeographicMapStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicTopViewGeographicMapStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [BasicTopViewGeographicMapStrings]::instance
        return $null
    }
}


