# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaData : JObject {
    [object] $NAME = $null
    [object] $LABEL = $null
    [object] $VALUE = $null
    static [object] $instance = $null

    static HtmlMetaData() {
        [HtmlMetaData]::instance = [HtmlMetaData]::new().jinit_HtmlMetaData_0()
    }

    [void] initFields_HtmlMetaData() {
        $this.NAME = 'HTMLMETA_NAME'
        $this.LABEL = 'HTMLMETA_LABEL'
        $this.VALUE = 'meta'
    }
    [object] jinit_HtmlMetaData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlMetaData()
        return $this
    }
    static [object] getInstance_0() {
        return [HtmlMetaData]::instance
        return $null
    }
}


