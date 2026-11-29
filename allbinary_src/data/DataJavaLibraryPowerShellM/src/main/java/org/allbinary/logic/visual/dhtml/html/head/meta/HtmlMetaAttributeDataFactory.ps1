# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta

class HtmlMetaAttributeDataFactory : JObject {
    [object] $NAME = $null
    [object] $HTTP_EQUIV = $null
    [object] $CONTENT = $null
    static [object] $instance = $null

    static HtmlMetaAttributeDataFactory() {
        [HtmlMetaAttributeDataFactory]::instance = [HtmlMetaAttributeDataFactory]::new().jinit_HtmlMetaAttributeDataFactory_0()
    }

    [void] initFields_HtmlMetaAttributeDataFactory() {
        $this.NAME = [HtmlMetaAttributeData]::new().jinit_HtmlMetaAttributeData_2(0, 'HTMLMETA_ATTRIBUTE_NAME')
        $this.HTTP_EQUIV = [HtmlMetaAttributeData]::new().jinit_HtmlMetaAttributeData_2(1, 'HTMLMETA_ATTRIBUTE_HTTPEQUIV')
        $this.CONTENT = [HtmlMetaAttributeData]::new().jinit_HtmlMetaAttributeData_2(2, 'HTMLMETA_ATTRIBUTE_CONTENT')
    }
    static [object] getInstance_0() {
        return [HtmlMetaAttributeDataFactory]::instance
        return $null
    }
    [object] jinit_HtmlMetaAttributeDataFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_HtmlMetaAttributeDataFactory()
        return $this
    }
}


