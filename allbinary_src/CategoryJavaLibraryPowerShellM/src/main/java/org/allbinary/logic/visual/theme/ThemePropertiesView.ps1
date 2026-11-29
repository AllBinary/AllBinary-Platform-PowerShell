# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme

class ThemePropertiesView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $themeInterface = $null

    [void] initFields_ThemePropertiesView() {
    }
    [object] jinit_ThemePropertiesView_1($themeInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_ThemePropertiesView()
        $this.themeInterface = $themeInterface_l
        return $this
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNameValueNodes_3($document, [ThemeData]::getInstance_0().NAME, $this.themeInterface.toHashMap_0())
        return $node
        return $null
    }
}


