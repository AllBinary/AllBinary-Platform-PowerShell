# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style

class StyleData : JObject {
    [object] $NAME = $null
    [object] $NAMEMAXLEN = 0
    static [object] $instance = $null

    static StyleData() {
        [StyleData]::instance = [StyleData]::new().jinit_StyleData_0()
    }

    [void] initFields_StyleData() {
        $this.NAME = 'STYLE_NAME'
        $this.NAMEMAXLEN = 255
    }
    static [object] getInstance_0() {
        return [StyleData]::instance
        return $null
    }
    [object] jinit_StyleData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StyleData()
        return $this
    }
}


