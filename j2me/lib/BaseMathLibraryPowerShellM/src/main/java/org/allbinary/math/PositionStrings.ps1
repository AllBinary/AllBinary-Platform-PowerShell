# Generated Code Do Not Modify
# package org.allbinary.math

class PositionStrings : JObject {
    [object] $X = $null
    [object] $Y = $null
    [object] $X_LABEL = $null
    [object] $Y_LABEL = $null
    [object] $Z_LABEL = $null
    [object] $DX_LABEL = $null
    [object] $DY_LABEL = $null
    [object] $DZ_LABEL = $null
    static [object] $instance = $null

    static PositionStrings() {
        [PositionStrings]::instance = [PositionStrings]::new().jinit_PositionStrings_0()
    }

    [void] initFields_PositionStrings() {
        $this.X = 'x'
        $this.Y = 'y'
        $this.X_LABEL = 'x: '
        $this.Y_LABEL = 'y: '
        $this.Z_LABEL = 'z: '
        $this.DX_LABEL = 'dx: '
        $this.DY_LABEL = 'dy: '
        $this.DZ_LABEL = 'dz: '
    }

    [object] jinit_PositionStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_PositionStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [PositionStrings]::instance
        return $null
    }
}


