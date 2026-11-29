# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class PathData : JObject {
    [object] $OFFSET = 0
    static [object] $instance = $null

    static PathData() {
        [PathData]::instance = [PathData]::new().jinit_PathData_0()
    }

    [void] initFields_PathData() {
        $this.OFFSET = 400
    }

    [object] jinit_PathData_0() {
        $this.jinit_JObject_0()
        $this.initFields_PathData()
        return $this
    }
    static [object] getInstance_0() {
        return [PathData]::instance
        return $null
    }
}


