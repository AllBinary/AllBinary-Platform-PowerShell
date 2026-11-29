# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class GraphicItemBuilder : JObject {

    [void] initFields_GraphicItemBuilder() {
    }
    [object] jinit_GraphicItemBuilder_0() {
        $this.jinit_JObject_0()
        $this.initFields_GraphicItemBuilder()
        return $this
    }
    static [object] getInstance_1($node) {
        $graphicItemName = $node.getNodeName_0()
        if (($graphicItemName.compareTo_1([PointsDomUtil]::getInstance_0().LINES) -eq 0)) {
            return [LinesGraphicItem]::new().jinit_LinesGraphicItem_1($node)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Graphic Item Does Not Exist: ' + $graphicItemName)))
        }
        return $null
    }
}


