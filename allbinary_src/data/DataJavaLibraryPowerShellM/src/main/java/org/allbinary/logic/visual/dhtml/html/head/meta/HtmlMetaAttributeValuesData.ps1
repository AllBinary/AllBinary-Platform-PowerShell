# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeValuesData : JObject {
    [object] $ABSTRACT = $null
    [object] $DESCRIPTION = $null
    [object] $KEYWORDS = $null
    static [object] $instance = $null

    static HtmlMetaAttributeValuesData() {
        [HtmlMetaAttributeValuesData]::instance = [HtmlMetaAttributeValuesData]::new().jinit_HtmlMetaAttributeValuesData_0()
    }

    [void] initFields_HtmlMetaAttributeValuesData() {
        $this.ABSTRACT = 'abstract'
        $this.DESCRIPTION = 'description'
        $this.KEYWORDS = 'keywords'
    }
    static [object] getInstance_0() {
        return [HtmlMetaAttributeValuesData]::instance
        return $null
    }
    [object] jinit_HtmlMetaAttributeValuesData_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlMetaAttributeValuesData()
        return $this
    }
}


