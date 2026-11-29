# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleData : JObject {
    [object] $NAME = $null
    [object] $TEXT = $null
    [object] $VIEWNAMEKEY = $null
    [object] $MAXLEN = 0
    static [object] $instance = $null

    static TitleData() {
        [TitleData]::instance = [TitleData]::new().jinit_TitleData_0()
    }

    [void] initFields_TitleData() {
        $this.NAME = 'TITLE_NAME'
        $this.TEXT = 'TITLE_TEXT'
        $this.VIEWNAMEKEY = 'Title'
        $this.MAXLEN = 255
    }
    static [object] getInstance_0() {
        return [TitleData]::instance
        return $null
    }
    [object] jinit_TitleData_0() {
        $this.jinit_JObject_0()
        $this.initFields_TitleData()
        return $this
    }
}


