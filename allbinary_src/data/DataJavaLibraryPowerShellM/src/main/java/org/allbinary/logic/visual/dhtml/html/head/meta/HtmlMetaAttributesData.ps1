# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributesData : JObject {
    [object] $NAME_VALUE = $null
    [object] $HTTP_EQUIV_VALUE = $null
    static [object] $instance = $null

    static HtmlMetaAttributesData() {
        [HtmlMetaAttributesData]::instance = [HtmlMetaAttributesData]::new().jinit_HtmlMetaAttributesData_0()
    }

    [void] initFields_HtmlMetaAttributesData() {
        $this.NAME_VALUE = 'name'
        $this.HTTP_EQUIV_VALUE = 'http-equiv'
    }
    static [object] getInstance_0() {
        return [HtmlMetaAttributesData]::instance
        return $null
    }
    [object] jinit_HtmlMetaAttributesData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlMetaAttributesData()
        return $this
    }
}


