# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools

class GraphicItemFactory : JObject {
    [object] $graphicItems = $null
    [object] $DEFAULT = $null
    static [object] $instance = $null

    static GraphicItemFactory() {
        [GraphicItemFactory]::instance = [GraphicItemFactory]::new().jinit_GraphicItemFactory_0()
    }

    [void] initFields_GraphicItemFactory() {
        $this.DEFAULT = [SelectionToolFactory]::new().jinit_SelectionToolFactory_0()
    }
    static [object] getInstance_0() {
        return [GraphicItemFactory]::instance
        return $null
    }
    [object] jinit_GraphicItemFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GraphicItemFactory()
        $this.graphicItems = [StdUtil]::getInstance_0().createHashMap_0()
        $this.graphicItems.put_2([LinesGraphicItem]::getStaticName_0(), [LinesGraphicItemFactory]::new().jinit_LinesGraphicItemFactory_0())
        return $this
    }
    [object] getInstance_1([string]$itemName) {
        $graphicsItemInterfaceFactoryInterface = $this.graphicItems.get_1($itemName)
        if (([JR]::isNull($graphicsItemInterfaceFactoryInterface))) {
            $graphicsItemInterfaceFactoryInterface = $this.DEFAULT
        }
        return $graphicsItemInterfaceFactoryInterface
        return $null
    }
    [object] getInstance_1([object]$graphicItemNodeList) {
        $numberOfItems = $graphicItemNodeList.size_0()
        $graphicItemHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        if ([LOGGING]::contains_1([LOGGING]::MENUEVENT)) {
        }
        $index = 0
        for (; ($index -lt $numberOfItems); $index++) {
            $graphicItem = [GraphicItemBuilder]::getInstance_1($graphicItemNodeList.get_1($index))
            $graphicItemHashMap.put_2($graphicItem.getTreeNode_0(), $graphicItem)
        }
        return $graphicItemHashMap
        return $null
    }
}


