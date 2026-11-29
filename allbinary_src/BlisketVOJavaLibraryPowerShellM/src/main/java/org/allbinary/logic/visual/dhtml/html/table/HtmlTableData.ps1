# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table

class HtmlTableData : JObject {
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $NONE = $null
    [object] $TOP = $null
    [object] $BOTTOM = $null
    [object] $TOPBOT = $null
    [object] $SIDES = $null
    [object] $ALL = $null
    [object] $BORDERED = $null
    [object] $BASIC = $null
    [object] $ROWS = $null
    [object] $FRAMES = $null
    static [object] $instance = $null

    static HtmlTableData() {
        [HtmlTableData]::instance = [HtmlTableData]::new().jinit_HtmlTableData_0()
    }

    [void] initFields_HtmlTableData() {
        $this.LEFT = [CommonStrings]::getInstance_0().LEFT
        $this.RIGHT = [CommonStrings]::getInstance_0().RIGHT
        $this.NONE = 'none'
        $this.TOP = 'top'
        $this.BOTTOM = 'bottom'
        $this.TOPBOT = 'topbot'
        $this.SIDES = 'sides'
        $this.ALL = 'all'
        $this.BORDERED = 'border'
        $this.BASIC = 'basic'
        $this.ROWS = 'rows'
        $this.FRAMES = [object[]]@($this.NONE, $this.TOP, $this.BOTTOM, $this.TOPBOT, $this.SIDES, $this.ALL, $this.BORDERED)
    }

    [object] jinit_HtmlTableData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlTableData()
        return $this
    }
    static [object] getInstance_0() {
        return [HtmlTableData]::instance
        return $null
    }
}


