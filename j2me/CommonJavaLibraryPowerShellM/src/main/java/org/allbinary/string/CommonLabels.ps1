# Generated Code Do Not Modify
# package org.allbinary.string

class CommonLabels : JObject {
    [object] $WIDTH_LABEL = $null
    [object] $HEIGHT_LABEL = $null
    [object] $END_LABEL = $null
    [object] $TOTAL_LABEL = $null
    [object] $INDEX_LABEL = $null
    [object] $START_LABEL = $null
    [object] $COMMAND_LABEL = $null
    [object] $NAME_LABEL = $null
    [object] $START = $null
    [object] $ELAPSED = $null
    [object] $CURRENT = $null
    [object] $NEXT = $null
    [object] $ITEM_LABEL = $null
    [object] $RESULT_ = $null
    [object] $COLON_SEP = $null
    static [object] $instance = $null

    static CommonLabels() {
        [CommonLabels]::instance = [CommonLabels]::new().jinit_CommonLabels_0()
    }

    [void] initFields_CommonLabels() {
        $this.WIDTH_LABEL = ' Width: '
        $this.HEIGHT_LABEL = ' Height: '
        $this.END_LABEL = 'End: '
        $this.TOTAL_LABEL = 'Total: '
        $this.INDEX_LABEL = 'index: '
        $this.START_LABEL = 'Start: '
        $this.COMMAND_LABEL = 'Command: '
        $this.NAME_LABEL = 'Name: '
        $this.START = $this.START_LABEL
        $this.ELAPSED = ' Elapsed: '
        $this.CURRENT = ' Current: '
        $this.NEXT = 'Next'
        $this.ITEM_LABEL = 'Item: '
        $this.RESULT_ = 'Result: '
        $this.COLON_SEP = ': '
    }

    [object] jinit_CommonLabels_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommonLabels()
        return $this
    }
    static [object] getInstance_0() {
        return [CommonLabels]::instance
        return $null
    }
}


